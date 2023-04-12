From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atsi: init at 0.0.11
Date: Wed, 12 Apr 2023 09:12:49 +0000
Message-ID: <185105.rc1163851256@nixpkgs.nixlore.dev>
In-Reply-To: <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
References: <185105@nixpkgs.nixlore.dev> <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185105#discussion_r1163851256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atsi/default.nix b/pkgs/tools/misc/atsi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Instant rootless Alpine shells";
> +    homepage = "https://github.com/queer/atsi";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ dit7ya ];

```suggestion
    maintainers = with maintainers; [ dit7ya ];
    # unresolved imports `nix::sched::clone`, `nix::sched::CloneFlags`
    broken = stdenv.isDarwin;
```
