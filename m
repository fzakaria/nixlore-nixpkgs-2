From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] thunderbird-91: init at 91.0
Date: Mon, 16 Aug 2021 08:10:13 +0000
Message-ID: <134291.rc689324269@nixpkgs.nixlore.dev>
In-Reply-To: <134291.rc689321118@nixpkgs.nixlore.dev>
References: <134291@nixpkgs.nixlore.dev> <134291.rc689321118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134291#discussion_r689324269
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

(since this is a backport, it's probably not needed in this PR, just wanted to bring this up)
