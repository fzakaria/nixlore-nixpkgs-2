From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbw: 1.4.0 -> 1.4.1
Date: Wed, 03 Nov 2021 10:18:23 +0000
Message-ID: <143941.rc741787540@nixpkgs.nixlore.dev>
In-Reply-To: <143941.rc741782833@nixpkgs.nixlore.dev>
References: <143941@nixpkgs.nixlore.dev> <143941.rc741782833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143941#discussion_r741787540
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -22,19 +22,22 @@
>    # pass-import
>  , withPass ? false
>  , pass
> +
> +  # git-credential-helper
> +, withGitCredential ? false

https://github.com/NixOS/nixpkgs/pull/144408/files
