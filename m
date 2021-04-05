From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Mon, 05 Apr 2021 11:45:01 +0000
Message-ID: <117878.rc607048119@nixpkgs.nixlore.dev>
In-Reply-To: <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r607048119
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hey-mail/default.nix b/pkgs/applications/networking/mailreaders/hey-mail/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "hey-mail";
> +  version = "1.1.0";
> +
> +  src = fetchurl {

It would be nice to have a comment here explaining where to scratch the download link, or better, add to the package an `updateScript` that would do it automatically, see an example for `zoom-us`.
