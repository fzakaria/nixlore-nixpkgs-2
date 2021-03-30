From: "fuwa25519" <fuwa25519@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Tue, 30 Mar 2021 06:28:35 +0000
Message-ID: <117868.rc603815200@nixpkgs.nixlore.dev>
In-Reply-To: <117868.rc602940249@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev> <117868.rc602940249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868#discussion_r603815200
X-GitHub-Login: fuwa25519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wownero.nix b/pkgs/applications/blockchains/wownero.nix
> @@ -1,40 +1,26 @@
> [...]
>  
>    src = fetchgit {
>      url = "https://git.wownero.com/wownero/wownero.git";
>      rev = "v${version}";
> -    sha256 = "15443xv6q1nw4627ajk6k4ghhahvh82lb4gyb8nvq753p2v838g3";
> -    fetchSubmodules = false;
> +    sha256 = "055hiz8xjkh6v5cx5igwahkzk8cp8z014aw7hl5q8vbpmhv9jfjf";
> +    fetchSubmodules = true;

Hmm, you want me to update the project submodules or is it something that can be done within nix?
