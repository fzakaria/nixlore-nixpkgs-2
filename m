From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove tomfitzhenry@ as maintainer for some packages
Date: Sun, 23 Jul 2023 02:41:02 +0000
Message-ID: <244953.rc1271372115@nixpkgs.nixlore.dev>
In-Reply-To: <244953.rc1271371143@nixpkgs.nixlore.dev>
References: <244953@nixpkgs.nixlore.dev> <244953.rc1271371143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244953#discussion_r1271372115
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/siglo/default.nix b/pkgs/applications/misc/siglo/default.nix
> @@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/theironrobin/siglo";
>      changelog = "https://github.com/theironrobin/siglo/tags/v${version}";
>      license = licenses.mpl20;
> -    maintainers = with maintainers; [ tomfitzhenry ];

Done, and applied throughout PR.
