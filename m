From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Fri, 14 Apr 2023 11:54:55 +0000
Message-ID: <224483.rc1166740606@nixpkgs.nixlore.dev>
In-Reply-To: <224483.rc1159767951@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev> <224483.rc1159767951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#discussion_r1166740606
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -0,0 +1,73 @@
> [...]
> +
> +(Note: the above graph will render if you view this markdown on GitHub, or when using [mermaid](https://mermaid.js.org/))
> +
> +In this scenario even though k3s 1.24 is still technically supported when the NixOS 23.05
> +release is cut, since it goes EOL before the NixOS 23.11 release is made, we would
> +not want to include it. Similarly, k3s 1.25 would go EOL before NixOS 23.11.
> +
> +As such, we should only include k3s 1.26 in the 23.05 release.

> That seems true, but I also think that you can only encounter that issue if you're running an unsupported NixOS release. It seems totally expected that an unsupported NixOS release isn't supported, which I think sums up the issue there.

I mean, if someone wants to run unsupported NixOS release and get backports of patch releases for k3s, it's not really hard to do it (I would even go to fairly trivial in my experience), but you have to do it yourself or pay someone to do it.
