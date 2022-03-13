From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Sun, 13 Mar 2022 19:54:39 +0000
Message-ID: <162984.rc825496049@nixpkgs.nixlore.dev>
In-Reply-To: <162984.patch.ceedfe8c21f2@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev> <162984.patch.ceedfe8c21f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#discussion_r825496049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Lightning-fast and Powerful Code Editor written in Rust";
> +    homepage = "https://github.com/lapce/lapce";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ elliot ];
> +    platforms = platforms.unix;
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    broken = stdenv.isDarwin;
```
