From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 12:47:45 +0000
Message-ID: <107892.rc550476545@nixpkgs.nixlore.dev>
In-Reply-To: <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev> <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#discussion_r550476545
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/herbe/default.nix b/pkgs/applications/misc/herbe/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "dudik";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0358i5jmmlsvy2j85ij7m1k4ar2jr5lsv7y1c58dlf9710h186cv";
> +  };
> +

```suggestion

inherit patches;

```
