From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Sun, 13 Feb 2022 21:18:23 +0000
Message-ID: <159899.rc805416628@nixpkgs.nixlore.dev>
In-Reply-To: <159899.rc805416036@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.rc805416036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r805416628
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/hook.sh b/pkgs/development/tools/rust/bindgen/hook.sh
> @@ -0,0 +1,9 @@
> +# populates LIBCLANG_PATH and BINDGEN_EXTRA_CLANG_ARGS for rust projects that depend on the bindgen crate

the logic shares a lot with the sibling wrapper.sh, so it makes sense to me to leave them together. But if you prefer it this way, I can change.
