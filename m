From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsc: init at 2.7.6
Date: Mon, 20 Feb 2023 15:41:29 +0000
Message-ID: <217235.rc1112107637@nixpkgs.nixlore.dev>
In-Reply-To: <217235.patch.d897ab40f228@nixpkgs.nixlore.dev>
References: <217235@nixpkgs.nixlore.dev> <217235.patch.d897ab40f228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217235#discussion_r1112107637
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nsc/default.nix b/pkgs/tools/system/nsc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A tool for creating NATS account and user access configurations";
> +    homepage = "https://github.com/nats-io/nsc";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ cbrewster ];
> +    mainProgram = "nsc";
> +  };

```suggestion
  meta = {
    description = "A tool for creating NATS account and user access configurations";
    homepage = "https://github.com/nats-io/nsc";
    license = with lib.licenses; [ asl20 ];
    maintainers = with lib.maintainers; [ cbrewster ];
    mainProgram = "nsc";
  };
```
