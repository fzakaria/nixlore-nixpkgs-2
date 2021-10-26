From: "uniquepointer" <uniquepointer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] your-editor: init at 1203
Date: Tue, 26 Oct 2021 22:30:57 +0000
Message-ID: <142895.rc736970413@nixpkgs.nixlore.dev>
In-Reply-To: <142895.rc736929969@nixpkgs.nixlore.dev>
References: <142895@nixpkgs.nixlore.dev> <142895.rc736929969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142895#discussion_r736970413
X-GitHub-Login: uniquepointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "your-editor";
> +  version = "1203";

Yes exactly this, I could suggest tags to the repo owner if absolutely necessary.
