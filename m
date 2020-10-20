From: "ldenefle" <ldenefle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-chglog: init at 0.9.1
Date: Tue, 20 Oct 2020 14:27:36 +0000
Message-ID: <100582.rc508556686@nixpkgs.nixlore.dev>
In-Reply-To: <100582.rc508538880@nixpkgs.nixlore.dev>
References: <100582@nixpkgs.nixlore.dev> <100582.rc508538880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100582#discussion_r508556686
X-GitHub-Login: ldenefle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "git-chglog";
> +    repo = "git-chglog";
> +    rev = version;
> +    sha256 = "08x7w1jlvxxvwnz6pvkjmfd3nqayd8n15r9jbqi2amrp31z0gq0p";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "CHANGELOG generator implemented in Go (Golang).";

done
