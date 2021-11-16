From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build vaultwarden: "it requires rustc 1.57 or newer"
Date: Tue, 16 Nov 2021 07:15:02 +0000
Message-ID: <146215.c969941976@nixpkgs.nixlore.dev>
In-Reply-To: <146215@nixpkgs.nixlore.dev>
References: <146215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146215#issuecomment-969941976
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like vaultwarden's Cargo.toml has a `rust-version = "1.57"` in the 1.23.0 release, but somehow https://github.com/NixOS/nixpkgs/pull/143331 was working when I tested it. I guess that the Rust changes in the staging-next merge are causing this.
