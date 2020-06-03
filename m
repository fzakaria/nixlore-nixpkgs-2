From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: Add support for SMTP-STARTTLS/SMTP-SSL
Date: Wed, 03 Jun 2020 09:28:56 +0000
Message-ID: <89390.rc434433413@nixpkgs.nixlore.dev>
In-Reply-To: <89390.rc434393363@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev> <89390.rc434393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390#discussion_r434433413
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -16,6 +16,13 @@
>      ++ optionals (mysql != null) [ libmysqlclient mysql ]
>      ++ optional (postgresql != null) postgresql);
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/inverse-inc/sope/pull/50.diff";

Oh, last time I checked they actually weren't merged yet.  Besides that you're of course right anyways. ;)
