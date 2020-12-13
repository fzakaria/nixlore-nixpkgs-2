From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Sun, 13 Dec 2020 12:26:01 +0000
Message-ID: <106546.rc541915167@nixpkgs.nixlore.dev>
In-Reply-To: <106546.rc540447152@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev> <106546.rc540447152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#discussion_r541915167
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorSha256 = "0scywhllxk1m6456wggdmn7sgvy5x3gz2xnyfq9jnvvzap8byr2v";
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-w"
> +    "-s"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Version=v${version}"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Revision=${commitSha}"

Ok. I'm now specifically setting it to it's default of `<unknown>`

https://github.com/06kellyjac/nixpkgs/blob/nerdctl/pkgs/applications/networking/cluster/nerdctl/default.nix#L35
