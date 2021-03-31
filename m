From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 22:08:14 +0000
Message-ID: <118172.rc605251597@nixpkgs.nixlore.dev>
In-Reply-To: <118172.rc605243457@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.rc605243457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605251597
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -46,5 +46,6 @@ buildPythonApplication rec {
>      maintainers = [ lib.maintainers.raskin ];
>      platforms = with lib.platforms; linux ++ darwin;

I dont understand. Why ?
