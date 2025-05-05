From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Mon, 05 May 2025 00:13:02 +0000
Message-ID: <167076.rc2072752120@nixpkgs.nixlore.dev>
In-Reply-To: <167076.rc2072567179@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.rc2072567179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r2072752120
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1389,6 +1389,7 @@ in
>    tuptime = handleTest ./tuptime.nix { };
>    turbovnc-headless-server = handleTest ./turbovnc-headless-server.nix { };
>    turn-rs = handleTest ./turn-rs.nix { };
> +  tusd = handleTest ./tusd.nix {};

Done.

But where can I read about `runTest` vs `handleTest`?
