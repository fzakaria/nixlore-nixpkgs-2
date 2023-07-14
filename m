From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Fri, 14 Jul 2023 11:25:23 +0000
Message-ID: <242442.rc1263623527@nixpkgs.nixlore.dev>
In-Reply-To: <242442.rc1261585119@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.rc1261585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1263623527
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +let
> +  pname = "edge-runtime";
> +  version = "1.6.6";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

I think it makes it hard tuo understand at a glance which attributes are used and which are not. Its a matter of personal preference really. I know this can spark lively debate though, i can understand if you disagree .
