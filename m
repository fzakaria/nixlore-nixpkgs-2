From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sun, 24 Jan 2021 14:13:32 +0000
Message-ID: <110394.rc563298614@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#discussion_r563298614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -2,6 +2,7 @@
>  , git, bash, gzip, openssh, pam
>  , sqliteSupport ? true
>  , pamSupport ? true
> +, nixosTests

Can you drop this commit?
