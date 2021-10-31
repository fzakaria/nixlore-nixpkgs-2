From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Sun, 31 Oct 2021 17:50:21 +0000
Message-ID: <144012.rc739855149@nixpkgs.nixlore.dev>
In-Reply-To: <144012.rc739854260@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev> <144012.rc739854260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#discussion_r739855149
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, fetchFromGitHub
> +}:
> +let
> +  pname = "ndn-tools";
> +  version = "0.7.1";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

For that to work it has to be a `rec`
