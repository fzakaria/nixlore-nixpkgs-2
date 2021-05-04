From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 04 May 2021 17:16:36 +0000
Message-ID: <121714.rc625962652@nixpkgs.nixlore.dev>
In-Reply-To: <121714.patch.64f2ba269fc4@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev> <121714.patch.64f2ba269fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#discussion_r625962652
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tnat64/default.nix b/pkgs/tools/networking/tnat64/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      TNAT64 is an interceptor which redirects outgoing TCPv4 connections
> +      through NAT64, thus enabling an application running on an IPv6-only host
> +      to communicate with the IPv4 world, even if that application does not
> +      support IPv6 at all.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.rnhmjoj ];

optional: 
```suggestion
    maintainers = with maintainers; [ rnhmjoj ];
```
