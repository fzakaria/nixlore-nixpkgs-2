From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] soundux: init at 0.2.7
Date: Wed, 07 Jul 2021 21:35:53 +0000
Message-ID: <129571.rc665721616@nixpkgs.nixlore.dev>
In-Reply-To: <129571@nixpkgs.nixlore.dev>
References: <129571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129571#discussion_r665721616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "soundux";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Soundux";
> +    repo = "Soundux";
> +    rev = version;
> +    fetchSubmodules = true;

Do we have any of the deps there already in nixpkgs? If so they should be devondered.
