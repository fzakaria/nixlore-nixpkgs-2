From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: 0.10.0 -> 0.11.0
Date: Thu, 28 Oct 2021 00:39:14 +0000
Message-ID: <143173.rc737940537@nixpkgs.nixlore.dev>
In-Reply-To: <143173.rc737772184@nixpkgs.nixlore.dev>
References: <143173@nixpkgs.nixlore.dev> <143173.rc737772184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143173#discussion_r737940537
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
> @@ -70,5 +77,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ xiorcale ] ++ teams.pantheon.members;
>      platforms = platforms.linux;
>      license = licenses.gpl3;
> +    mainProgram = "com.github.stsdc.monitor";

Not weird, almost every package I maintains (monitor, notejot, khronos, taxi, torrential, ..., and all Pantheon packages) follows RDNN scheme for executable name. I guess I will consider creating alias only if https://github.com/elementary/default-settings/issues/84 is accepted by elementary 🤷
