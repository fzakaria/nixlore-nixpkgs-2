From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] thunderbird-91: init at 91.0
Date: Mon, 16 Aug 2021 08:06:00 +0000
Message-ID: <134291.rc689321118@nixpkgs.nixlore.dev>
In-Reply-To: <134291.patch.c9f62c7d3e9b@nixpkgs.nixlore.dev>
References: <134291@nixpkgs.nixlore.dev> <134291.patch.c9f62c7d3e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134291#discussion_r689321118
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27348,6 +27361,9 @@ in
>  
>    wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
>  
> +  # Only used for new Thunderbird 91.x
> +  wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/91/wrapper.nix { };

Is there prior art into naming wrappers ?
I'm just wondering if `gpgWrapThunderbird` or something more indicative of what it wraps it with would be clearer for outsiders ?
Just a small thought, no strong feelings here.
