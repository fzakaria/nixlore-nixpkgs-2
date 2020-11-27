From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Fri, 27 Nov 2020 22:13:19 +0000
Message-ID: <96368.rc531796977@nixpkgs.nixlore.dev>
In-Reply-To: <96368.rc529967970@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.rc529967970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r531796977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3557,6 +3557,16 @@
> [...]
>    };
> +  islandusurper = {
> +    email = "ashagua@gmail.com";
> +    name = "Lyle Mantooth";
> +    github = "IslandUsurper";
> +    githubId = 17701;
> +    keys = [{
> +      longkeyid = "rsa3072/0x6DB52EAE123A5789";

Please put this into a separate commit with the message ``maintainers: add islandusurper``.
