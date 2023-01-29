From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac2all: init at version 5.1
Date: Sun, 29 Jan 2023 13:49:08 +0000
Message-ID: <206026.rc1089965639@nixpkgs.nixlore.dev>
In-Reply-To: <206026.patch.a6b406e5afed@nixpkgs.nixlore.dev>
References: <206026@nixpkgs.nixlore.dev> <206026.patch.a6b406e5afed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206026#discussion_r1089965639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flac2all/default.nix b/pkgs/applications/audio/flac2all/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # Has no standard tests, so we verify a few imports instead.
> +  doCheck = false;
> +  pythonImportsCheck = [ "flac2all_pkg.vorbis" "flac2all_pkg.mp3" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Multi process, clustered, FLAC to multi codec audio converter with tagging support";

```suggestion
    description = "Multi process, clustered, FLAC to multi codec audio converter with tagging support";
```
