From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 09:39:51 +0000
Message-ID: <220724.rc1133662379@nixpkgs.nixlore.dev>
In-Reply-To: <220724.rc1133391358@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev> <220724.rc1133391358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#discussion_r1133662379
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/add-Cargo.lock.patch b/pkgs/tools/misc/wasm-tools/add-Cargo.lock.patch
> @@ -0,0 +1,2168 @@
> +diff --git a/Cargo.lock b/Cargo.lock

Thanks for the tip @figsoda! I prefer to keep the Cargo.lock so that we can run tests (which require git submodules)
