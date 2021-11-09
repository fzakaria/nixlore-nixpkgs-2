From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 14:43:13 +0000
Message-ID: <145157.rc745683514@nixpkgs.nixlore.dev>
In-Reply-To: <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745683514
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "stargate-libcds";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "stargateaudio";
> +    repo = pname;

```suggestion
    repo = "libcds";
```
