From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: patchShebangs instead of specifying interpreter at use site
Date: Sat, 15 Oct 2022 15:37:48 +0000
Message-ID: <196140.rc996321180@nixpkgs.nixlore.dev>
In-Reply-To: <196140.rc996313262@nixpkgs.nixlore.dev>
References: <196140@nixpkgs.nixlore.dev> <196140.rc996313262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196140#discussion_r996321180
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -13,6 +19,8 @@ stdenvNoCC.mkDerivation rec {
>  
>    passthru.tests = nixosTests.freshrss;
>  
> +  buildInputs = [ php ];

oh thanks for the explanation. Did not know that. Maybe your solution is fine enough, because in the next step when using it php is required.
