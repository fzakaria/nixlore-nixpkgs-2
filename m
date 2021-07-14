From: "morganava" <morganava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Wed, 14 Jul 2021 13:44:02 +0000
Message-ID: <128440.rc669628470@nixpkgs.nixlore.dev>
In-Reply-To: <128440.rc667534403@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.rc667534403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r669628470
X-GitHub-Login: morganava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  unpackPhase = ''
> +    echo "unpacking $src..."
> +    tar -xvf $src
> +  '';
> +
> +  installPhase = ''
> +    # deploy icon

What does the preInstall hook here do?
