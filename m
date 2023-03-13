From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 20:48:58 +0000
Message-ID: <219548.rc1134599207@nixpkgs.nixlore.dev>
In-Reply-To: <219548.patch.1b88a5bc22dc@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev> <219548.patch.1b88a5bc22dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#discussion_r1134599207
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvr/default.nix b/pkgs/development/libraries/openvr/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  cmakeFlags = [ "-DUSE_SYSTEM_JSONCPP=ON" "-DBUILD_SHARED=1" ];
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/ValveSoftware/openvr";
> +    description = "An API and runtime that allows access to VR hardware from multiple vendors without requiring that applications have specific knowledge of the hardware they are targeting";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ pedrohlc Scrumplex ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
