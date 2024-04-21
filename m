From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: init at 1.6.6
Date: Sun, 21 Apr 2024 20:31:41 +0000
Message-ID: <259840.c2068189795@nixpkgs.nixlore.dev>
In-Reply-To: <259840@nixpkgs.nixlore.dev>
References: <259840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259840#issuecomment-2068189795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/pbsds/.cache/nixpkgs-review/pr-259840-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
error:
       … while querying the derivation named 'koodo-reader-1.6.6'
...
       error: attribute 'rev' missing

       at /home/pbsds/.cache/nixpkgs-review/pr-259840-2/nixpkgs/pkgs/by-name/ko/koodo-reader/package.nix:118:74:

          117|     broken = stdenv.isDarwin;
          118|     changelog = "https://github.com/troyeguo/koodo-reader/releases/tag/${src.rev}";
             |                                                                          ^
          119|     description = "A cross-platform ebook reader";
```
