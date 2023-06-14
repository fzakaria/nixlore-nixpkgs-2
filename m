From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: init at 2.8
Date: Wed, 14 Jun 2023 12:49:49 +0000
Message-ID: <237680.rc1229567419@nixpkgs.nixlore.dev>
In-Reply-To: <237680.rc1229562132@nixpkgs.nixlore.dev>
References: <237680@nixpkgs.nixlore.dev> <237680.rc1229562132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237680#discussion_r1229567419
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +}:
> +buildDotnetModule rec {
> +  pname = "networkminer";
> +  version = "2.8";
> +
> +  src = fetchurl {
> +    # Upstream does not provide versioned releases, a mirror has been uploaded
> +    # to archive.org

netresec only serves downloads to browser user agents, which web.archive.org can't snapshot :(
