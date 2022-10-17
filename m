From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-show-asm: init at 0.1.24
Date: Mon, 17 Oct 2022 14:10:27 +0000
Message-ID: <196390.rc997113865@nixpkgs.nixlore.dev>
In-Reply-To: <196390.rc997110222@nixpkgs.nixlore.dev>
References: <196390@nixpkgs.nixlore.dev> <196390.rc997110222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196390#discussion_r997113865
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-show-asm/test-add.nix b/pkgs/development/tools/rust/cargo-show-asm/test-add.nix
> @@ -0,0 +1,19 @@
> +# Test the basic usage of cargo-asm on x86_64.

You mean a sub-directory for the test? Kind of overkill. Maybe renaming it to `test-basic-x86_64.nix` should be fine.
