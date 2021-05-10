From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.relation-algebra: init
Date: Mon, 10 May 2021 19:15:23 +0000
Message-ID: <122362.rc629619289@nixpkgs.nixlore.dev>
In-Reply-To: <122362.rc629355999@nixpkgs.nixlore.dev>
References: <122362@nixpkgs.nixlore.dev> <122362.rc629355999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122362#discussion_r629619289
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/aac-tactics/default.nix b/pkgs/development/coq-modules/aac-tactics/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  defaultVersion = with versions; switch coq.coq-version [
> +    { case = "8.13"; out = "8.13.0"; }
> +    { case = "8.12"; out = "8.12.0"; }
> +    { case = "8.11"; out = "8.11.0"; }
> +    { case = "8.10"; out = "8.10.0"; }
> +    { case = "8.9"; out = "8.9.0"; }
> +    { case = "8.8"; out = "8.8.0"; }
> +    { case = "8.6"; out = "8.6.0"; }

Yes. But I was talking about the version of `aac-tactics`.
