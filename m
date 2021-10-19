From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Tue, 19 Oct 2021 13:05:12 +0000
Message-ID: <142171.rc731844271@nixpkgs.nixlore.dev>
In-Reply-To: <142171.patch.a227cd1a2abd@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.patch.a227cd1a2abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r731844271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  version = "8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "tryone144";
> +    repo = "picom";
> +    rev = "5e0215abab83f11628703bfd279d618bca4ce5ef";
> +    sha256 = "1ajv396p5421clwzm3am08gcp9nqqrwp2v92g6n0vwxqnx7c2di8";
> +    fetchSubmodules = true;

The module file is empty https://github.com/yshui/picom/blob/v8.2/.gitmodules
