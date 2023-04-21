From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-luarocks-packages script broken
Date: Fri, 21 Apr 2023 20:16:00 +0000
Message-ID: <227475.c1518292693@nixpkgs.nixlore.dev>
In-Reply-To: <227475@nixpkgs.nixlore.dev>
References: <227475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227475#issuecomment-1518292693
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I'm running it properly. If you can point me to good docs for this process then that might help.

When I check out the latest `master` it fails with something silly:

```bash
$ git rev-parse HEAD
8c6d3cbdc0dab17d4affb8fa75bfd216cacdd33a
$ maintainers/scripts/update-luarocks-packages
  File "/local/apps/camerone/nixpkgs-public-contrib/maintainers/scripts/update-luarocks-packages", line 206
    editor.run()
TabError: inconsistent use of tabs and spaces in indentation
```
