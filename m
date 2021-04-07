From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Wed, 07 Apr 2021 12:01:46 +0000
Message-ID: <91318.rc608589396@nixpkgs.nixlore.dev>
In-Reply-To: <91318.rc606384951@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.rc606384951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r608589396
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/doh-proxy-rust/cargo-lock.patch b/pkgs/servers/dns/doh-proxy-rust/cargo-lock.patch
> @@ -0,0 +1,838 @@
> +diff --git a/Cargo.lock b/Cargo.lock

Unfortunately, upstream has rejected this in the past: https://github.com/jedisct1/doh-server/issues/31
