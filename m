From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Sat, 28 Jan 2023 10:17:43 +0000
Message-ID: <206817.rc1089708641@nixpkgs.nixlore.dev>
In-Reply-To: <206817.rc1081439910@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.rc1081439910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1089708641
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    version = "4.7.0-beta.4";
> +
> +    src = fetchFromGitHub {
> +      owner = "geph-official";
> +      repo = "gephgui-pkg";
> +      rev = "6439945d6baa4b2a43bed7fa5a55ddbfcfc099be";
> +      hash = "sha256-0cisnOJFaZHMb+KXdV5pbAayegtDPUHSWG/NMAuQJ4A=";
> +      fetchSubmodules = true;

The submodule is only used to keep them in sync. Our gephgui-wry is used.
