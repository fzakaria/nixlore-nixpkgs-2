From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] pulsar: 1.104.0 -> 1.106.0
Date: Fri, 21 Jul 2023 06:57:16 +0000
Message-ID: <244583.rc1270293793@nixpkgs.nixlore.dev>
In-Reply-To: <244583.patch.321258cff56c@nixpkgs.nixlore.dev>
References: <244583@nixpkgs.nixlore.dev> <244583.patch.321258cff56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244583#discussion_r1270293793
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -23,13 +23,13 @@
>  
>  let
>    pname = "pulsar";
> -  version = "1.104.0";
> +  version = "1.106.0";

#243972 does a bump to 107, is this an oversight?
