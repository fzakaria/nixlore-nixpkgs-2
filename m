From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Mon, 05 Sep 2022 14:23:34 +0000
Message-ID: <189522.rc962958578@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc962325842@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc962325842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r962958578
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Mail processing and filtering utility";
> -    homepage = "http://www.procmail.org/";
> +    homepage = "https://github.com/BuGlessRB/procmail";

This commit removes references to procmail.org for source code location: https://github.com/BuGlessRB/procmail/commit/0f184bf97b91600b2ab87dc9c0567014968fb53d however there is indeed no mention of the official homepage. 
Since the procmail.org has been showing the same empty page for 2 years: https://web.archive.org/web/20200815041923/http://www.procmail.org/ I thought github link would be more helpful to package users. Please note also that the mailing-lists currently indicated in the README as being @procmail.org are also nonfunctional.
