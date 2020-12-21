From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Mon, 21 Dec 2020 10:57:14 +0000
Message-ID: <107077.rc546640897@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc546377709@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc546377709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546640897
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5222,6 +5222,10 @@
>      githubId = 10626;
>      name = "Andreas Wagner";
>    };
> +  lrworth = {
> +    email = "luke@worth.id.au";
> +    name = "Luke Worth";

Disagree: if they're optional in the file, and a contributor says "are these really optional? I'd rather not put them in" I don't think digging that information up is a very nice thing to do.
