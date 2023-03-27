From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.30.1 -> 2.31
Date: Mon, 27 Mar 2023 04:58:59 +0000
Message-ID: <223326.rc1148786145@nixpkgs.nixlore.dev>
In-Reply-To: <223326.patch.2c4676444a26@nixpkgs.nixlore.dev>
References: <223326@nixpkgs.nixlore.dev> <223326.patch.2c4676444a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223326#discussion_r1148786145
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -57,6 +57,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = with lib; {
>      homepage    = "https://newsboat.org/";
> +    changelog   = "https://github.com/newsboat/newsboat/blob/${src.rev}/CHANGELOG.md";

Nice!
