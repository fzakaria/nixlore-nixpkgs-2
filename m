From: "wandersoncferreira" <wandersoncferreira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Mon, 05 Apr 2021 13:25:00 +0000
Message-ID: <117878.rc607086216@nixpkgs.nixlore.dev>
In-Reply-To: <117878.rc607048119@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.rc607048119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r607086216
X-GitHub-Login: wandersoncferreira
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

@doronbehar  The idea here is that the `updateScript` will pull info from the download link like `version` and `ref` dynamically? So if we trigger update it will try to build the package with the latest version available in the download link?
