From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 03:40:44 +0000
Message-ID: <178052.rc905691265@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905691265
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  #patches = [
> +  #  (substituteAll {
> +  #    src = ./fix-polaris-web-path.patch;
> +  #    inherit polaris-web;
> +  #  })
> +  #];

These comments should be removed
