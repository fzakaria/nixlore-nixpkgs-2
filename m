From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Thu, 19 Jan 2023 15:51:52 +0000
Message-ID: <204521.rc1081470550@nixpkgs.nixlore.dev>
In-Reply-To: <204521.patch.7d1f7b6b09b4@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev> <204521.patch.7d1f7b6b09b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#discussion_r1081470550
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
> @@ -8,7 +8,7 @@ buildNpmPackage {
>      cd frontend
>    '';
>  
> -  npmDepsHash = "sha256-NAtZ85WjiQn9w0B9Y78XL+tSsshHlaXS8+WtojFJmGg=";
> +  npmDepsHash = "sha256-NAtZ85WjiQn9w0B9Y78XL+tSsshHlaXS8+WtojFJmGg";

(Why was this done?)
