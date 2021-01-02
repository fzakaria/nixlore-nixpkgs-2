From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.11.0 -> 1.12.0
Date: Sat, 02 Jan 2021 18:59:40 +0000
Message-ID: <108229.rc550910363@nixpkgs.nixlore.dev>
In-Reply-To: <108229.patch.a500ff1c5196@nixpkgs.nixlore.dev>
References: <108229@nixpkgs.nixlore.dev> <108229.patch.a500ff1c5196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108229#discussion_r550910363
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "TomWright";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1xyh41vb2rypajjzbysw6k8x39bna8j3fmxcqyjcrqs0dzx78nk3";
> +    sha256 = "sha256-69igz0Q7pT0f6PsbZWHcwUiTKRTTzj7r5E6E5ExUoJo=";

I think you can remove this prefix.
