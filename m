From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandorgue: 0.3.1-r2333 -> 3.8.0-1, add darwin support
Date: Sat, 15 Oct 2022 17:10:00 +0000
Message-ID: <195134.rc996331355@nixpkgs.nixlore.dev>
In-Reply-To: <195134.rc996311202@nixpkgs.nixlore.dev>
References: <195134@nixpkgs.nixlore.dev> <195134.rc996311202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195134#discussion_r996331355
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
> @@ -1,32 +1,56 @@
> [...]
> +  version = "3.8.0-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "GrandOrgue";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-VXf2B5NK6lrcNXUiTTjYhfBVrTWusyadD+5ySkmelsI=";
> +    fetchSubmodules = true;

Done.
