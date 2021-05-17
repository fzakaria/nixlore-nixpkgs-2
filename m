From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Mon, 17 May 2021 19:28:33 +0000
Message-ID: <122828.rc633807284@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc633672464@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc633672464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r633807284
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
> @@ -0,0 +1,7 @@
> +{
> +    url = "https://github.com/OpenModelica/OpenModelica/";
> +    rev = "08fd3f9144235f209a4ed7602bfadb32b1823628";
> +    sha256 = "0clgqk9ilnr43iyl5sdzwfzqpnw9amfy1npdgkpgm1wfnsvz6xrw";
> +    fetchSubmodules = true;

fetchFromGitHub downloads zip's without submodules.
