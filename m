From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Tue, 20 Oct 2020 16:37:10 +0000
Message-ID: <100143.rc508677603@nixpkgs.nixlore.dev>
In-Reply-To: <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev> <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#discussion_r508677603
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,104 +1,187 @@
> [...]
> +let
> +  version = "3.17.8";
> +
> +  # The official release uses gtk2 and contains the version tag.
> +  gtk2src = {
> +    rev = version;
> +    sha256 = "0l4f8q11iyj8pi120lrapgq51k5j64xf0jlczkzbm99rym752ch5";
> +  };

On a 2nd thought. gtk2 is deprecated, why should we even bother supporting it?
