From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:30:28 +0000
Message-ID: <106073.rc537061493@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537061493
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -1,13 +1,154 @@
> [...]
> +      address = mkOption {
> +        type = types.str;
> +        description = ''
> +          The subnet of this host.
> +
> +          Subnets can either be single MAC, IPv4 or IPv6 addresses, in which case
> +          a subnet consisting of only that single address is assumed, or they can
> +          be a IPv4 or IPv6 network address with a prefixlength.

```suggestion
          be a IPv4 or IPv6 network address with a prefix length.
```
