From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: init at 21.01
Date: Fri, 19 Mar 2021 23:28:58 +0000
Message-ID: <116054.rc598021017@nixpkgs.nixlore.dev>
In-Reply-To: <116054.rc597995449@nixpkgs.nixlore.dev>
References: <116054@nixpkgs.nixlore.dev> <116054.rc597995449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116054#discussion_r598021017
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    hashes = {
> +      x86 = "0k6vg85ld8i2pcv5sv3xbvf3swqh9qj8hf2jcpadssys3yyidqyj";
> +      x64 = "1yfanx98fizj8d2s87yxgsy30zydx7h5w9wf4wy3blgsp0vkbjb3";
> +      arm = "04iah9vijm86r8rbkhxig86fx3lpag4xi7i3vq7gfrlwkymclhm1";
> +      arm64 = "0a26ginpb22aydcyvffxpbi7lxh4sgs9gb6cj96qqx7cnf7bk2ri";
> +    };
> +    sha256 = hashes."${platform}";

The problem right now is that releases are only published in some posts on the 7-zip forums. The next release should be open source, which means I'll be reworking this package anyway.
