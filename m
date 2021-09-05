From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sun, 05 Sep 2021 02:16:24 +0000
Message-ID: <136696.c913072863@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913072863
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to post the same thing. I don't think we need the file as well.

Regarding the format comment, are you referring to the spaces introduced to make it prettier ? I can remove those.

There is a comment in the code that says
```
        # Print the following statistics:
        # - user time for the shell
        # - system time for the shell
        # - user time for all child processes
        # - system time for all child processes
```

I was thinking that by adding the text in the after the `:` then we could get rid of it and it would be clearer to the user. I mostly added the empty spaces to make it easier to read.
