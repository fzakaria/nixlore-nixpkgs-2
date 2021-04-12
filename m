From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 11:04:15 +0000
Message-ID: <119132.rc611532535@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611532535
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

Just a thought, but do we need the package.json?
Is that because they don't commit it in the upstream repo?
I'm just a little concern about committing package.json as it might require freqent changes.
