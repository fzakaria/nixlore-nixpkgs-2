From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 11:25:43 +0000
Message-ID: <119132.rc611545558@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611532535@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611532535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611545558
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

I also quite dislike having to copy the `package.json` and having to regenerate the  `yarn.nix` each update, but it seems necessary :confused:
