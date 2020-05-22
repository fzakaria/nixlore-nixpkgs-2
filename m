From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Move all wrappings to a single wrapper Nix function
Date: Fri, 22 May 2020 18:19:33 +0000
Message-ID: <88620.rc429391812@nixpkgs.nixlore.dev>
In-Reply-To: <88620.patch.f93918bdc387@nixpkgs.nixlore.dev>
References: <88620@nixpkgs.nixlore.dev> <88620.patch.f93918bdc387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88620#discussion_r429391812
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -302,6 +302,7 @@ mapAliases ({
>    msf = metasploit; # added 2018-04-25
>    libmsgpack = msgpack; # added 2018-08-17
>    mssys = ms-sys; # added 2015-12-13
> +  mpv-with-scripts = throw "Use wrapMpv for editing the environment of mpv"; # added 20120-05-22

Look at us, living in 2020, when @doronbehar is living in 20120 :P
