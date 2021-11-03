From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbw: 1.4.0 -> 1.4.1
Date: Wed, 03 Nov 2021 10:16:32 +0000
Message-ID: <143941.rc741786204@nixpkgs.nixlore.dev>
In-Reply-To: <143941.rc741782833@nixpkgs.nixlore.dev>
References: <143941@nixpkgs.nixlore.dev> <143941.rc741782833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143941#discussion_r741786204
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

i also had that in mind, lastpass-cli just copies that: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/security/lastpass-cli/default.nix#L41

let me file a new pr.
