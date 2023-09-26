From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 21:29:31 +0000
Message-ID: <254813.rc1337803547@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337550283@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337550283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337803547
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +          ${unusual}
> +        '')
> +        ++
> +        (optional (relevantExtractions == [ ]) ''
> +          You have configured Rosenpass, but you have not configured Wireguard via any of:
> +          ${itemize (descriptions extractions)}
> +          ${unusual}
> +        '');

Yes. But quite helpful...
