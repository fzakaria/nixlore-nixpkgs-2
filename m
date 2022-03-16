From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Wed, 16 Mar 2022 15:30:43 +0000
Message-ID: <150898.rc828151768@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r828151768
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,96 @@
> [...]
> +        json_set '.boringssl.sha256' "$boringssl_new_sha256"
> +        commit_msg="$commit_msg
> +
> +lsquic: $lsquic_old_version -> $lsquic_new_version"
> +    fi
> +fi
> +
> +git commit --verbose --message "$commit_msg" -- versions.json shards.nix

Previously it didn't commit the shards.nix.
