From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: init at 0.4.1
Date: Tue, 05 Sep 2023 06:48:19 +0000
Message-ID: <243047.rc1315443524@nixpkgs.nixlore.dev>
In-Reply-To: <243047.patch.6d643df41ec1@nixpkgs.nixlore.dev>
References: <243047@nixpkgs.nixlore.dev> <243047.patch.6d643df41ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243047#discussion_r1315443524
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +        version = "1.3.24";
> +
> +        src = fetchPypi {
> +          inherit pname version;
> +          sha256 = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
> +        };
> +
> +        postInstall = ''

Can you document why this is needed?
