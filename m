From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Wed, 02 Dec 2020 14:24:40 +0000
Message-ID: <104401.c737261644@nixpkgs.nixlore.dev>
In-Reply-To: <104401@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#issuecomment-737261644
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand, could you make an example of using some python library together with staticjinja (the executable), and having the second interfere with the first?

I typically just do something like this (taken from the README):

```
$ mkdir templates
$ vim templates/index.html
$ staticjinja watch
Building index.html...
Templates built.
Watching 'templates' for changes...
Press Ctrl+C to stop.
```

Basically I just use it as a simple way to run a template engine. As far as I can see there [isn't even a way](https://stackoverflow.com/questions/4828406/import-a-python-module-into-a-jinja-template) to use additional python libraries when running it like this.
