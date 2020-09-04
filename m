From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Fri, 04 Sep 2020 20:01:33 +0000
Message-ID: <96895.rc483821964@nixpkgs.nixlore.dev>
In-Reply-To: <96895.patch.ae10b6e64e90@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev> <96895.patch.ae10b6e64e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#discussion_r483821964
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lyrebird/default.nix b/pkgs/applications/audio/lyrebird/default.nix
> @@ -0,0 +1,63 @@
> +{ python3Packages
> +, lib
> +, fetchFromGitHub
> +, makeWrapper

makeWrapper isn't needed I think
