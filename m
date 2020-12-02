From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Wed, 02 Dec 2020 16:10:33 +0000
Message-ID: <105674.rc534291287@nixpkgs.nixlore.dev>
In-Reply-To: <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev> <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#discussion_r534291287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "A decentralized app for code collaboration";
> +    homepage = "https://radicle.xyz/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ xwvvvvwx ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}
> +

You have one final newline to many.
