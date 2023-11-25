From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 25 Nov 2023 22:17:30 +0000
Message-ID: <228099.rc1405246403@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1364507188@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1364507188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1405246403
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vharfbuzz/default.nix b/pkgs/development/python-modules/vharfbuzz/default.nix
> @@ -8,11 +8,11 @@
>  
>  buildPythonPackage rec {
>    pname = "vharfbuzz";
> -  version = "0.2.0";
> +  version = "0.1.4";

Actually it was nixpkgs not upstream that was to blame here :-) our uharfbuzz was too old, and I was planning to send a PR at some point to upgrade it... of course in the meantime it has already been upgraded, so this indeed no longer an issue.
