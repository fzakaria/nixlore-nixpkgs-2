From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: Install git credential helper without an option
Date: Wed, 03 Nov 2021 12:15:18 +0000
Message-ID: <144408.rc741878076@nixpkgs.nixlore.dev>
In-Reply-To: <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
References: <144408@nixpkgs.nixlore.dev> <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144408#discussion_r741878076
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -24,7 +24,7 @@
>  , pass
>  
>    # git-credential-helper
> -, withGitCredential ? false
> +, withGitCredential ? true

I don't think we need an option for this, we can install it always.
