From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Sat, 11 Feb 2023 04:08:33 +0000
Message-ID: <215626.rc1103510036@nixpkgs.nixlore.dev>
In-Reply-To: <215626.rc1103499573@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.rc1103499573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1103510036
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # Upstream does the same: https://github.com/hwittenborn/celeste/blob/765dfa2/justfile#L1-L3
> +  cargoBuildFlags = [ "--bin" "celeste-tray" ];
> +  postConfigure = ''
> +    cargoBuildHook
> +    cargoBuildFlags=
> +  '';
> +
> +  RUSTC_BOOTSTRAP = 1;

Yay, subjectivity. 😕 something something style guide something something.

@dotlambda I was going to take a final look at this tomorrow, though if you're fine with just @figsoda's review, feel free to merge.
