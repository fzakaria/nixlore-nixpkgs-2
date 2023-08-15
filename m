From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatekeeper: 3.12.0 -> 3.13.0
Date: Tue, 15 Aug 2023 10:12:00 +0000
Message-ID: <249129.rc1294419376@nixpkgs.nixlore.dev>
In-Reply-To: <249129.rc1294296032@nixpkgs.nixlore.dev>
References: <249129@nixpkgs.nixlore.dev> <249129.rc1294296032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249129#discussion_r1294419376
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/gatekeeper/default.nix b/pkgs/applications/networking/cluster/gatekeeper/default.nix
> @@ -2,17 +2,19 @@
> [...]
> +  version = "3.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "open-policy-agent";
>      repo = "gatekeeper";
>      rev = "v${version}";
> -    sha256 = "sha256-DGLod05gmDzItPOBaGc2X/oMXSzvH932Wa44R+DUt/U=";
> +    sha256 = "sha256-7ciI8KgkC1NRYP8bFW5RnZ2oLXaCuPHQBd2tvgQ+YO8=";

fixed in https://github.com/NixOS/nixpkgs/pull/249129/commits/73f7d31627796709b9578f52cfa1548a954938c6
