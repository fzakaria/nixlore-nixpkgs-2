From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 0.111.0 -> 0.111.4
Date: Sat, 20 Jun 2020 16:03:24 +0000
Message-ID: <91154.rc443141286@nixpkgs.nixlore.dev>
In-Reply-To: <91154.patch.a68c7e0fa7dc@nixpkgs.nixlore.dev>
References: <91154@nixpkgs.nixlore.dev> <91154.patch.a68c7e0fa7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91154#discussion_r443141286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -128,12 +123,16 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
>    };
>  
>    meta = with lib; {
>      homepage = "https://home-assistant.io/";
>      description = "Open-source home automation platform running on Python 3";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ dotlambda globin mic92 ];
> +    tests.nixos = nixosTests.fish;

This should be in the `passthru`.
