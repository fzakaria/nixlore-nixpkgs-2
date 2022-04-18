From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Mon, 18 Apr 2022 19:03:49 +0000
Message-ID: <165477.rc852339279@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc849296005@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc849296005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r852339279
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -1,10 +1,24 @@
> [...]
> +, withCloudflareZlib ? true
>  }:
>  
> +let
> +  cloudflareZlib = fetchFromGitHub {
> +    owner = "ningfei";
> +    repo = "zlib";
> +    rev = "gcc.amd64";

Please take another look @SuperSandro2000.
