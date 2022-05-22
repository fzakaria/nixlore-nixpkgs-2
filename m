From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Sun, 22 May 2022 13:58:42 +0000
Message-ID: <168480.rc878866288@nixpkgs.nixlore.dev>
In-Reply-To: <168480.rc878763338@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.rc878763338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r878866288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8630,11 +8618,6 @@ with pkgs;
>    # with different versions we pin Go for all versions.
>    # Upstream partially documents used Go versions here
>    # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
> -  nomad_1_1 = callPackage ../applications/networking/cluster/nomad/1.1.nix {

Done.
