From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbin: init at 0.1.4
Date: Tue, 08 Nov 2022 14:15:04 +0000
Message-ID: <200195.rc1016687338@nixpkgs.nixlore.dev>
In-Reply-To: <200195.patch.bc2eeb02ab82@nixpkgs.nixlore.dev>
References: <200195@nixpkgs.nixlore.dev> <200195.patch.bc2eeb02ab82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200195#discussion_r1016687338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bbin/default.nix b/pkgs/development/tools/bbin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D bbin $out/bin/bbin
> +    wrapProgram $out/bin/bbin \
> +      --prefix PATH : "${lib.makeBinPath [ babashka jdk ]}"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/babashka/bbin";
> +    description = "Install any Babashka script or project with one command.";

```suggestion
    description = "Install any Babashka script or project with one command";
```

Short `description` should never end with period or any punctuation.
