From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 09:07:27 +0000
Message-ID: <128052.rc658613796@nixpkgs.nixlore.dev>
In-Reply-To: <128052.patch.c6ff243b2dc5@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev> <128052.patch.c6ff243b2dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#discussion_r658613796
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/AkihiroSuda/lima";
> +    description = "Linux virtual machines (on macOS, in most cases)";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ anhduy ];
> +    platforms = with platforms; linux ++ darwin;

Not needed, it's the same as the default set by `buildGoModule`. 
```suggestion
```
