From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytcast: init at version 1.3.0
Date: Thu, 15 Sep 2022 04:06:04 +0000
Message-ID: <191220.rc971503084@nixpkgs.nixlore.dev>
In-Reply-To: <191220.patch.8efcba2e383c@nixpkgs.nixlore.dev>
References: <191220@nixpkgs.nixlore.dev> <191220.patch.8efcba2e383c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191220#discussion_r971503084
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytcast/default.nix b/pkgs/tools/misc/ytcast/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "A tool to cast YouTube videos from the command-line";
> +    homepage = "https://github.com/MarcoLucidi01/ytcast";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ waelwindows ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
`buildGoModule` sets default one.
