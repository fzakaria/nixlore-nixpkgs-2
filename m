From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: init at 2.0.785
Date: Tue, 09 May 2023 21:01:04 +0000
Message-ID: <192829.rc1189127637@nixpkgs.nixlore.dev>
In-Reply-To: <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
References: <192829@nixpkgs.nixlore.dev> <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192829#discussion_r1189127637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/git-credential-manager/default.nix b/pkgs/development/tools/misc/git-credential-manager/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +        mv $executable $out/bin/unpatched
> +        makeWrapper $out/bin/unpatched/$(basename $executable) $executable \
> +          --suffix LD_LIBRARY_PATH : $out/lib/git-credential-manager
> +      fi
> +    done
> +  '';
> +
> +  meta = with lib; {

meta should be last
