From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sat, 04 Mar 2023 11:40:03 +0000
Message-ID: <218300.rc1125446858@nixpkgs.nixlore.dev>
In-Reply-To: <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1125446858
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "~adnano";
> +    repo = "wmenu";
> +    rev = version;
> +    hash = "sha256-mS4qgf2sjgswasZXsmnbIWlqVv+Murvx1/ob0G3xsws=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

sorry, i didnt include in my patch, but you need to add fetchpatch to list of arguments to this file
