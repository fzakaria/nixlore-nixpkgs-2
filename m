From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.10.1 -> 3.10.2
Date: Sat, 12 Nov 2022 03:17:53 +0000
Message-ID: <200560.rc1020667191@nixpkgs.nixlore.dev>
In-Reply-To: <200560.rc1019975072@nixpkgs.nixlore.dev>
References: <200560@nixpkgs.nixlore.dev> <200560.rc1019975072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200560#discussion_r1020667191
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "helm";
>      repo = "helm";
>      rev = "v${version}";
> -    sha256 = "sha256-OyU97zyN7fZMZAD2BEp8TW2z2E9Rl/yeiVkQaJ1GWZk=";
> +    sha256 = "sha256-ly48zSsi+dV4te68LX8NtaJ9eLC46sSakExR2a+3b5U=";
>    };
>    vendorSha256 = "sha256-vyHT/N5lat/vqM2jK4Q+jJOtZpS52YCYGcJqfa5e0KM=";

there were no vendor changes in this release https://github.com/helm/helm/compare/v3.10.1...v3.10.2
