From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespelunker: init at 1.0.0
Date: Mon, 05 Jun 2023 14:08:34 +0000
Message-ID: <236073.rc1218129431@nixpkgs.nixlore.dev>
In-Reply-To: <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
References: <236073@nixpkgs.nixlore.dev> <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236073#discussion_r1218129431
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codespelunker/default.nix b/pkgs/development/tools/codespelunker/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    description = "A command code search tool";
> +    homepage = "https://github.com/boyter/cs";
> +    license = with licenses; [ mit unlicense ];
> +    maintainers = with maintainers; [ viraptor ];
> +  };

```suggestion
    mainProgram = "cs";
  };
```
