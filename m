From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.colored-man-pages: init at unstable-2022-04-30
Date: Thu, 17 Nov 2022 16:05:51 +0000
Message-ID: <201645.rc1025393011@nixpkgs.nixlore.dev>
In-Reply-To: <201645.rc1025383056@nixpkgs.nixlore.dev>
References: <201645@nixpkgs.nixlore.dev> <201645.rc1025383056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201645#discussion_r1025393011
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/colored-man-pages.nix b/pkgs/shells/fish/plugins/colored-man-pages.nix
> @@ -0,0 +1,19 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "colored-man-pages";
> +  version = "unstable-2022-04-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "patrickf1";
> +    repo = "colored_man_pages.fish";
> +    rev = version;

Ah sorry I did a last minute modification to match the version name as in other fish plugins and forgot to change it there. I did not notice it on my end as the package path was already in my nix store and Nix did not try to re download it.

It's now fixed thanks!
