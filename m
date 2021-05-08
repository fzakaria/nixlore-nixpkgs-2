From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: init at 6.14.44-4r5870
Date: Sat, 08 May 2021 19:17:10 +0000
Message-ID: <122160.rc628786208@nixpkgs.nixlore.dev>
In-Reply-To: <122160.patch.3dedde77e26d@nixpkgs.nixlore.dev>
References: <122160@nixpkgs.nixlore.dev> <122160.patch.3dedde77e26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122160#discussion_r628786208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/picoscope/default.nix b/pkgs/applications/science/electronics/picoscope/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +let
> +  pkg = stdenv.mkDerivation rec {
> +    pname = "picoscope";
> +    # Make sure to update the dependencies to the correct versions when
> +    # updating here!
> +    version = "6.14.44-4r5870";
> +
> +    srcs = let base = "http://labs.picotech.com/debian/pool/main";

```suggestion
    srcs = let base = "https://labs.picotech.com/debian/pool/main";
```
