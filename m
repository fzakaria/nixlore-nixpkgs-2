From: "sebastinez" <sebastinez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 20 Jul 2023 07:39:25 +0000
Message-ID: <244417.rc1269058970@nixpkgs.nixlore.dev>
In-Reply-To: <244417.rc1268724200@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.rc1268724200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1269058970
X-GitHub-Login: sebastinez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "radicle-dev";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-LS6zYpMg0LanRL2M8ioGG8Ys07TPT/3hP7geEGehwxg=";
> +    repo = "heartwood";
> +    rev = "b27313bc5c703c8a25343176c620c8652b815abc";

Hey @amesgen, we currently aren't updating the `version` since we didn't do a proper release of `0.8.0` yet.
Once heartwood is stable we will again follow semver conventions.

I think marking it with `-unstable-` and the date of the fetched commit is a good solution. 👍
