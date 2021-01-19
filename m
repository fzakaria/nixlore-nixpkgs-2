From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clips: 6.30 -> 6.31
Date: Tue, 19 Jan 2021 14:22:08 +0000
Message-ID: <109914.rc560210169@nixpkgs.nixlore.dev>
In-Reply-To: <109914.patch.065ffc2d14cd@nixpkgs.nixlore.dev>
References: <109914@nixpkgs.nixlore.dev> <109914.patch.065ffc2d14cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109914#discussion_r560210169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  stdenv.mkDerivation {
> -  version = "6.30";
> +  version = "6.31";
>    pname = "clips";
>    src = fetchurl {
> -    url = "mirror://sourceforge/clipsrules/CLIPS/6.30/clips_core_source_630.tar.Z";
> -    sha256 = "1r0m59l3mk9cwzq3nmyr5qxrlkzp3njls4hfv8ml85dmqh7n3ysy";
> +    url = "mirror://sourceforge/clipsrules/CLIPS/6.31/clips_core_source_630.tar.Z";

```suggestion
    url = "mirror://sourceforge/clipsrules/CLIPS/6.31/clips_core_source_631.tar.Z";
```
