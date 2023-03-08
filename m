From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: init at 1.6.0
Date: Wed, 08 Mar 2023 11:14:05 +0000
Message-ID: <220027.rc1129275745@nixpkgs.nixlore.dev>
In-Reply-To: <220027.patch.978b7cfd6046@nixpkgs.nixlore.dev>
References: <220027@nixpkgs.nixlore.dev> <220027.patch.978b7cfd6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220027#discussion_r1129275745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/go-licenses/default.nix b/pkgs/development/tools/misc/go-licenses/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/google/go-licenses/releases/tag/v${version}";
> +    description = "Reports on the licenses used by a Go package and its dependencies";
> +    homepage = "https://github.com/google/go-licenses";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ Luflosi ];
> +    platforms = platforms.unix;

```suggestion
```
default for buildGoModule
