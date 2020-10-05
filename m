From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logtop: init at 0.7
Date: Mon, 05 Oct 2020 19:39:20 +0000
Message-ID: <99593.rc499827978@nixpkgs.nixlore.dev>
In-Reply-To: <99593.patch.82535188259d@nixpkgs.nixlore.dev>
References: <99593@nixpkgs.nixlore.dev> <99593.patch.82535188259d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99593#discussion_r499827978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9734,4 +9734,14 @@
> [...]
> +  starcraft66 = {
> +    name = "Tristan Gosselin-Hane";
> +    email = "starcraft66@gmail.com";
> +    github = "starcraft66";
> +    githubId = 1858154;
> +    keys = [{
> +      "rsa4096/0x9D98CDACFF04FD78"
> +      "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"

This is a syntax error since an attribute-set always requires a name for each value.
In this case you'd want to write sth. like `{ longkeyid = "rsa4096..."; fingerprint = "8597 ..."; }`.
