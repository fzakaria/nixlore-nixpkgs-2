From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix 3.4 evaluation, mark others < 4.2 as broken
Date: Mon, 17 Jan 2022 06:25:55 +0000
Message-ID: <155194.rc785664616@nixpkgs.nixlore.dev>
In-Reply-To: <155194.patch.3ed5cf93b9b0@nixpkgs.nixlore.dev>
References: <155194@nixpkgs.nixlore.dev> <155194.patch.3ed5cf93b9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155194#discussion_r785664616
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -8,6 +8,7 @@ with lib;
>  
>  { version, sha256, patches ? []
>  , license ? lib.licenses.sspl
> +, broken ? false

Can we use something else to mark as deprecated, per https://www.mongodb.com/support-policy/lifecycles ?
