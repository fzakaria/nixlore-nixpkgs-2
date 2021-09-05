From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sun, 05 Sep 2021 02:46:19 +0000
Message-ID: <136696.c913075338@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913075338
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I’m saying is there could be some script parsing the `build time elapsed:` line from the log, and would therefore expect it to be formatted like it is now:

```
build time elapsed:  0m0.086s 0m0.029s 0m37.204s 0m4.915s
```

I don’t know whether there *is* such a script.
