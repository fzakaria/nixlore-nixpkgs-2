From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 16:39:16 +0000
Message-ID: <238746.rc1235527301@nixpkgs.nixlore.dev>
In-Reply-To: <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1235527301
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -24,7 +24,7 @@ javaPackages.mavenfod rec {
>  
>    mvnFetchExtraArgs.dontConfigure = true;
>    mvnParameters = "-DskipTests";
> -  mvnHash = "sha256-2MVlF3QIWiDvUlnMH4RLi2Od57aoh8zK/OmHqztOnZ4=";
> +  mvnHash = "sha256-bzYBSrCS9Kp+qnVO60h915Or1VWabphwLEu6lcBULuc=";

(note to self) this project seems kind of dead. there are really trivial PRs that haven't been merged in months :(

I threw in the enforce PR just to kind of see what will happen: georgewfraser/java-language-server#259
