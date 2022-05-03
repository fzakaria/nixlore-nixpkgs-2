From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add instructions to rename a package
Date: Tue, 03 May 2022 16:41:52 +0000
Message-ID: <142873.c1116309332@nixpkgs.nixlore.dev>
In-Reply-To: <142873@nixpkgs.nixlore.dev>
References: <142873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142873#issuecomment-1116309332
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckiee could that be implemented similar to https://github.com/NixOS/nixpkgs/pull/170992?

Those packages have no metadata indicating that they are renamed. Could that be interpolated or added in some way when we have the alias definitions in a `renamed.nix` file in `kgs/top-level/`?

So:
```
<some magic code>

badtouch = authoscope; # Project was renamed, added 20210626
bro = zeek; # Added 2019-09-29
codimd = hedgedoc; # Added 2020-11-29
...

</some magic code>
```
