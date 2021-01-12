From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 02:08:35 +0000
Message-ID: <109064.rc555464747@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc555456711@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc555456711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r555464747
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/abuse.sh b/pkgs/games/abuse/abuse.sh
> @@ -0,0 +1,18 @@
> +#! @shell@
> +
> +if grep datadir ~/.abuse/abuserc &>/dev/null; then

Good catch, I don't know. How could I find out? I'm having trouble finding the default set of packages.
