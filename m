From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Tue, 10 Dec 2024 17:45:47 +0000
Message-ID: <259092.rc1878548877@nixpkgs.nixlore.dev>
In-Reply-To: <259092.patch.a5de36518f15@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev> <259092.patch.a5de36518f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#discussion_r1878548877
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
> @@ -0,0 +1,207 @@
> [...]
> +    #
> +    # preSetup, postSetup, preShutdown and postShutdown may be possible, but
> +    # networkd is not likely to support script hooks like this directly. See:
> +    # https://github.com/systemd/systemd/issues/11629
> +    #
> +    # socketNamespace and interfaceNamespace can be implemented once networkd
> +    # supports setting a netdev's namespace. See:
> +    # https://github.com/systemd/systemd/issues/11629

I assume you meant

```suggestion
    # https://github.com/systemd/systemd/issues/11103
```

here?
