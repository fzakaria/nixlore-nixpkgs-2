From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openring: init at f13edb5d
Date: Sat, 03 Apr 2021 17:08:02 +0000
Message-ID: <118414.rc606686888@nixpkgs.nixlore.dev>
In-Reply-To: <118414.patch.fa07c270b63b@nixpkgs.nixlore.dev>
References: <118414@nixpkgs.nixlore.dev> <118414.patch.fa07c270b63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118414#discussion_r606686888
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openring/default.nix b/pkgs/applications/misc/openring/default.nix
> @@ -0,0 +1,24 @@
> +{ buildGoModule, fetchFromSourcehut, lib }:
> +buildGoModule rec {
> +  pname = "openring";
> +  version = "master";

Should I use something different for the version? Maybe this?

```suggestion
  version = "unstable-2021-04-03";
```
