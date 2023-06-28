From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Wed, 28 Jun 2023 22:07:59 +0000
Message-ID: <218590.rc1245857272@nixpkgs.nixlore.dev>
In-Reply-To: <218590@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1245857272
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/game-rs/Cargo.lock b/pkgs/misc/game-rs/Cargo.lock

I'd like to avoid adding this if possible. I see that game-rs has its own Cargo.lock, can we use cargoHash instead?
