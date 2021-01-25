From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pifi: init at 0.4.11
Date: Mon, 25 Jan 2021 21:38:11 +0000
Message-ID: <110814.rc564060660@nixpkgs.nixlore.dev>
In-Reply-To: <110814.patch.b8a347db93fc@nixpkgs.nixlore.dev>
References: <110814@nixpkgs.nixlore.dev> <110814.patch.b8a347db93fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110814#discussion_r564060660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pifi/gemset.nix b/pkgs/applications/audio/pifi/gemset.nix
> @@ -0,0 +1,137 @@
> [...]
> +    source = {
> +      remotes = ["https://rubygems.org"];
> +      sha256 = "0rn8z8hda4h41a64l0zhkiwz2vxw9b1nb70gl37h1dg2k874yrlv";
> +      type = "gem";
> +    };
> +    version = "2.0.10";
> +  };
> +}

Missing final new line.
