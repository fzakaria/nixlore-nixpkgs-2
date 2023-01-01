From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 14:21:19 +0000
Message-ID: <208537.rc1059758428@nixpkgs.nixlore.dev>
In-Reply-To: <208537.rc1059711377@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.rc1059711377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059758428
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -855,6 +855,39 @@ stripHash() {
>  }
>  
>  
> +propagatePropagatedDependencies() {

changed to `recordPropagatedDependencies`
