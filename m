From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Mon, 25 Apr 2022 15:25:02 +0000
Message-ID: <160181.rc857753988@nixpkgs.nixlore.dev>
In-Reply-To: <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev> <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#discussion_r857753988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  pname = "soundux";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Soundux";
> +    repo = "Soundux";
> +    rev = version;
> +    fetchSubmodules = true;

Vendoring so many libraries is not great.
