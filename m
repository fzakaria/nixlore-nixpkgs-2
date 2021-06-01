From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Tue, 01 Jun 2021 13:40:20 +0000
Message-ID: <114456.rc643112979@nixpkgs.nixlore.dev>
In-Reply-To: <114456.patch.06f7b8b2ce87@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev> <114456.patch.06f7b8b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#discussion_r643112979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4367,11 +4367,6 @@ in
>      util-linux = util-linuxMinimal;
>      jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
> -  elasticsearch7-oss = callPackage ../servers/search/elasticsearch/7.x.nix {

We need aliases entries for the removals.
