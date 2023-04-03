From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 07:03:33 +0000
Message-ID: <224383.rc1155555451@nixpkgs.nixlore.dev>
In-Reply-To: <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1155555451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 cdecrypt $out/bin/cdecrypt
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility that decrypts Wii U NUS content files.";

```suggestion
    description = "A utility that decrypts Wii U NUS content files";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
