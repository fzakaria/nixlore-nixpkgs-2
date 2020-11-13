From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Fri, 13 Nov 2020 23:35:32 +0000
Message-ID: <101893.rc523285502@nixpkgs.nixlore.dev>
In-Reply-To: <101893.rc519726060@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.rc519726060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r523285502
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/
> +    mv Python bin
> +    cp -r bin $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = false;

There are no tests.  I removed the doCheck line and it can find that out for itself ;-)
