From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Mon, 26 Apr 2021 16:00:41 +0000
Message-ID: <120733.rc620435553@nixpkgs.nixlore.dev>
In-Reply-To: <120733.patch.a690b4e1230d@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev> <120733.patch.a690b4e1230d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#discussion_r620435553
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-z/default.nix b/pkgs/shells/zsh/zsh-z/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp _zshz zsh-z.plugin.zsh $out/share/zsh-z
> +  '';
> +
> +  meta = with lib; {
> +    description = "Jump quickly to directories that you have visited frequently in the past, or recently";
> +    homepage = "https://github.com/agkozak/zsh-z";
> +    license = licenses.mit;
> +

```suggestion
```
