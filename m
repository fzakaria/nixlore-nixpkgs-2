From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: init at 0.4.1
Date: Wed, 06 Sep 2023 06:14:43 +0000
Message-ID: <243047.rc1316784162@nixpkgs.nixlore.dev>
In-Reply-To: <243047.rc1315443948@nixpkgs.nixlore.dev>
References: <243047@nixpkgs.nixlore.dev> <243047.rc1315443948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243047#discussion_r1316784162
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +          sha256 = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
> +        };
> +
> +        postInstall = ''
> +          sed -e 's:--max-worker-restart=5::g' -i setup.cfg
> +        '';
> +
> +        doCheck = false;

Not sure if it wasn't clear, but my proposal was to document this in the code.
