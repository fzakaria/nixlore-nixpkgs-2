From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Sun, 11 Apr 2021 23:30:57 +0000
Message-ID: <118007.rc611261551@nixpkgs.nixlore.dev>
In-Reply-To: <118007.rc604304456@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.rc604304456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r611261551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ sqlite ];
> +  cargoSha256 = "sha256-9Uv1F/o8gKhigmCp2xjdSCTLpvK66fKfkBQfWzY+KPk=";
> +
> +  meta = with lib; {
> +    description = "A private network system that uses WireGuard under the hood.";
> +    homepage = "https://github.com/tonarino/innernet";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.tomberek ];

```suggestion
    maintainers = with maintainers; [ _0x4A6F tomberek ];
```
