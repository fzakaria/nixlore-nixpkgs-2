From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Fri, 15 Oct 2021 15:30:23 +0000
Message-ID: <140994.rc729922609@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.4917dab8ceb6@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.4917dab8ceb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r729922609
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iptables.nix b/nixos/tests/iptables.nix
> @@ -0,0 +1,14 @@
> [...]
> +in
> +{
> +  name = "iptables";
> +
> +  machine = { ... }: { };
> +
> +  testScript = ''
> +    machine.succeed("cp -r ${iptables.src} ~/src")

Why is this copied instead of run from the source directory?
Why does this use `python310` instead of `python3`?
What do these tests test?
