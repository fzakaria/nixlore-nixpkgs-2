From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libei: init at 1.0.0rc1
Date: Thu, 18 May 2023 13:57:16 +0000
Message-ID: <232421.rc1197863797@nixpkgs.nixlore.dev>
In-Reply-To: <232421.rc1197684056@nixpkgs.nixlore.dev>
References: <232421@nixpkgs.nixlore.dev> <232421.rc1197684056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232421#discussion_r1197863797
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libei/default.nix b/pkgs/development/libraries/libei/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "libei";
> +  version = "1.0.0rc1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "libinput";
> +    repo = "libei";
> +    rev = "0.99.1";

Well, there are plausible reasons to FreeBSD doing this: they use a "specialized" fetcher for Github in a similar way we do: owner, repo, tag, hash. 
So it is easier to use the real tag instead of a "fantasy name".

(I remember a long time ago Openoffice did something similar: beta-2.0 = 1.99.99)

That being said, I opt to the real tag instead of fantasy version.
