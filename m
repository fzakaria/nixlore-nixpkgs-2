From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: unstable-2019-09-29 -> unstable-2021-04-10
Date: Wed, 14 Apr 2021 16:22:37 +0000
Message-ID: <119425.rc613394844@nixpkgs.nixlore.dev>
In-Reply-To: <119425.rc613383745@nixpkgs.nixlore.dev>
References: <119425@nixpkgs.nixlore.dev> <119425.rc613383745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119425#discussion_r613394844
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -3,26 +3,33 @@
> [...]
> -  pname = "mailman-web-unstable";
> -  version = "2019-09-29";
> +  pname = "mailman-web";
> +  version = "unstable-2021-04-10";
>    disabled = !isPy3k;
>  
>    src = fetchgit {
>      url = "https://gitlab.com/mailman/mailman-web";

Unfortunately not, because `fetchFromGitLab` doesn't support `leaveDotGit`.
