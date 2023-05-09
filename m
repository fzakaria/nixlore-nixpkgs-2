From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcledit: init at 0.2.7
Date: Tue, 09 May 2023 19:00:30 +0000
Message-ID: <230902.rc1189022750@nixpkgs.nixlore.dev>
In-Reply-To: <230902.patch.d17ecf568590@nixpkgs.nixlore.dev>
References: <230902@nixpkgs.nixlore.dev> <230902.patch.d17ecf568590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230902#discussion_r1189022750
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/hcledit/default.nix b/pkgs/tools/text/hcledit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorHash = "sha256-KwoauyXeDMMTUgtLvz6m28nvFSl5fptZzEvwFVC3n8g=";
> +
> +  meta = with lib; {
> +    description = "A command line editor for HCL";
> +    homepage = "https://github.com/minamijoyo/hcledit";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aleksana ];
> +    platforms = platforms.all;

`buildGoModule` defaults `meta.platforms` to `go.meta.platforms`
```suggestion
```
