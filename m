From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Tue, 30 Mar 2021 17:41:24 +0000
Message-ID: <118007.rc604304456@nixpkgs.nixlore.dev>
In-Reply-To: <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r604304456
X-GitHub-Login: 0x4A6F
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

You may also add `maintainers._0x4A6F`.
