From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes-rs: init at 1.4.4
Date: Sat, 28 Aug 2021 23:14:05 +0000
Message-ID: <135615.rc697929162@nixpkgs.nixlore.dev>
In-Reply-To: <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
References: <135615@nixpkgs.nixlore.dev> <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135615#discussion_r697929162
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/pipes-rs/default.nix b/pkgs/misc/screensavers/pipes-rs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = with lib; {
> +    description = "An over-engineered rewrite of pipes.sh in Rust";
> +    homepage = "https://github.com/lhvy/pipes-rs";
> +    license = licenses.apsl20;

`apsl20` is _Apple Public Source License 2.0_, but there are _Apache_ and _MIT_ license files in this project and also in `crates/pipes-rs/Cargo.toml`.
These can be looked up in `lib/licenses.nix`.
