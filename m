From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Wed, 14 Dec 2022 12:20:01 +0000
Message-ID: <206061.rc1048401296@nixpkgs.nixlore.dev>
In-Reply-To: <206061.rc1048375131@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev> <206061.rc1048375131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#discussion_r1048401296
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -248,6 +266,7 @@ in
>    };
>  
>    modsecurity-nginx = {
> +    name = "modsecurity";

Perhaps you should not use two modules at the same time. There may be conflicts, I haven't checked.
