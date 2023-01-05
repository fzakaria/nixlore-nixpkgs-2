From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notify-run: init at 0.0.15
Date: Thu, 05 Jan 2023 12:08:23 +0000
Message-ID: <208611.rc1062405055@nixpkgs.nixlore.dev>
In-Reply-To: <208611.patch.d2b722ce5dc4@nixpkgs.nixlore.dev>
References: <208611@nixpkgs.nixlore.dev> <208611.patch.d2b722ce5dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208611#discussion_r1062405055
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-run/default.nix b/pkgs/development/python-modules/notify-run/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  doCheck = false; # Depends on the entire machine learning world for no good reason
> +
> +  meta = with lib; {
> +    description = "notify.run lets you send notifications to your own phone or desktop with minimal fuss";
> +    homepage = "https://notify.run/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Please set a maintainer - https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers
