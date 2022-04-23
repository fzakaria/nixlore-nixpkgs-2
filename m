From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove ktosiek from the maintainers list
Date: Sat, 23 Apr 2022 14:05:15 +0000
Message-ID: <169948.rc856895800@nixpkgs.nixlore.dev>
In-Reply-To: <169948.patch.1976ab0a528e@nixpkgs.nixlore.dev>
References: <169948@nixpkgs.nixlore.dev> <169948.patch.1976ab0a528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169948#discussion_r856895800
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sstp/default.nix b/pkgs/tools/networking/sstp/default.nix
> @@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
>      description = "SSTP client for Linux";
>      homepage = "http://sstp-client.sourceforge.net/";
>      platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    maintainers = with maintainers; [ ];
```

Maybe just keep meta.maintainers an empty list.
