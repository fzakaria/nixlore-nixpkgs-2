From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompose: 1.21.0 -> 1.26.1
Date: Tue, 26 Apr 2022 07:53:45 +0000
Message-ID: <167189.rc858398598@nixpkgs.nixlore.dev>
In-Reply-To: <167189.patch.e40b63c1da1a@nixpkgs.nixlore.dev>
References: <167189@nixpkgs.nixlore.dev> <167189.patch.e40b63c1da1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167189#discussion_r858398598
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kompose/default.nix b/pkgs/applications/networking/cluster/kompose/default.nix
> @@ -1,26 +1,36 @@
> [...]
>    postInstall = ''
>      for shell in bash zsh; do
>        $out/bin/kompose completion $shell > kompose.$shell
>        installShellCompletion kompose.$shell
>      done
>    '';
>  
> +  passthru.tests.version = testVersion {

Oh there is f1c7f19e49190cf58041908f9c194431e2513688, fixing it now.

Edit: #170385
