From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-mail: init at unstable-2021-06-21
Date: Wed, 23 Jun 2021 04:19:10 +0000
Message-ID: <127696.rc656747006@nixpkgs.nixlore.dev>
In-Reply-To: <127696.rc655786372@nixpkgs.nixlore.dev>
References: <127696@nixpkgs.nixlore.dev> <127696.rc655786372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127696#discussion_r656747006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  pname = "elementary-mail";
> +  version = "unstable-2021-06-21";
> +
> +  repoName = "mail";
> +
> +  src = fetchFromGitHub {
> +    owner = "elementary";
> +    repo = repoName;

See:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/apps/elementary-photos/default.nix#L40-L46
https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/apps/elementary-photos/default.nix#L40-L47
Sure its a bit weird, and perhaps unnecessary, but I think all the applications should stay uniform.
