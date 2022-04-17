From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcoo: init at 2.1.0
Date: Sun, 17 Apr 2022 14:34:14 +0000
Message-ID: <168978.rc851764281@nixpkgs.nixlore.dev>
In-Reply-To: <168978.rc851679070@nixpkgs.nixlore.dev>
References: <168978@nixpkgs.nixlore.dev> <168978.rc851679070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168978#discussion_r851764281
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcoo/default.nix b/pkgs/applications/misc/calcoo/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "calcoo";
> +  version = "2.1.0";
> +
> +  src = fetchzip {
> +    name = pname + "-" + version;

The default here is `source`, and it is confusing to keep track on the messages.
