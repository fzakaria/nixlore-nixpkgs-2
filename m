From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 10:02:41 +0000
Message-ID: <118633.rc607714183@nixpkgs.nixlore.dev>
In-Reply-To: <118633.patch.dc8458345229@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.patch.dc8458345229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607714183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -395,7 +395,7 @@ in with py.pkgs; buildPythonApplication rec {
>      homepage = "https://home-assistant.io/";
>      description = "Open source home automation that puts local control and privacy first";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ globin mic92 hexa ];
> +    maintainers = with maintainers; [ globin mic92 ] ++ teams.home-assistant.members;

```suggestion
    maintainers = with maintainers; [ globin ] ++ teams.home-assistant.members;
```
