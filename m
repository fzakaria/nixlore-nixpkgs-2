From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mame-tools: init at 0.249
Date: Thu, 10 Nov 2022 00:11:45 +0000
Message-ID: <200300.rc1018530755@nixpkgs.nixlore.dev>
In-Reply-To: <200300.rc1018295633@nixpkgs.nixlore.dev>
References: <200300@nixpkgs.nixlore.dev> <200300.rc1018295633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200300#discussion_r1018530755
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -395,6 +395,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `nodePackages` package set now defaults to the LTS release in the `nodejs` package again, instead of being pinned to `nodejs-14_x`. Several updates to node2nix have been made for compatibility with newer Node.js and npm versions and a new `postRebuild` hook has been added for packages to perform extra build steps before the npm install step prunes dev dependencies.
>  
> -- boot.kernel.sysctl is defined as a freeformType and adds a custom merge option for "net.core.rmem_max" (taking the highest value defined to avoid conflicts between 2 services trying to set that value)
> +- `boot.kernel.sysctl` is defined as a freeformType and adds a custom merge option for "net.core.rmem_max" (taking the highest value defined to avoid conflicts between 2 services trying to set that value).

I will be a bit preciousist here: this fixup, being unrelated to mamt, should be relegated to another commit (or PR). It does nothing besides polluting the patch - and twice, here and in the generated XML.
