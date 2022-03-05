From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 3.1.1 -> 3.2.0
Date: Sat, 05 Mar 2022 20:41:19 +0000
Message-ID: <162927.rc820146056@nixpkgs.nixlore.dev>
In-Reply-To: <162927.patch.b0439f0bd269@nixpkgs.nixlore.dev>
References: <162927@nixpkgs.nixlore.dev> <162927.patch.b0439f0bd269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162927#discussion_r820146056
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
> @@ -44,7 +44,6 @@ python3Packages.buildPythonApplication rec {
>      '';
>      changelog = "https://github.com/streamlink/streamlink/raw/${version}/CHANGELOG.md";
>      license = licenses.bsd2;
> -    platforms = platforms.linux ++ platforms.darwin;

note, I removed this line as linux and darwin are the defaults already
