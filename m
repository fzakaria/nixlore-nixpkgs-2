From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avogadro2: 1.95.1 -> 1.97.0
Date: Tue, 04 Oct 2022 14:30:54 +0000
Message-ID: <194421.rc986945123@nixpkgs.nixlore.dev>
In-Reply-To: <194421.rc986920684@nixpkgs.nixlore.dev>
References: <194421@nixpkgs.nixlore.dev> <194421.rc986920684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194421#discussion_r986945123
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix b/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mmtf-cpp";
> -  version = "1.0.0";

Since it removes functionality from avogadro, maybe we just keep the old mmtf-cpp around for now? Avogadro seems to be the only user of this library.
