From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.fzf-fish: init at 5.6
Date: Tue, 09 Mar 2021 13:15:47 +0000
Message-ID: <115519.rc590358619@nixpkgs.nixlore.dev>
In-Reply-To: <115519@nixpkgs.nixlore.dev>
References: <115519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115519#discussion_r590358619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fishtape3.nix b/pkgs/shells/fish/plugins/fishtape3.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "100% pure-Fish test runner";
> +    homepage = "https://github.com/jorgebucaran/fishtape";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pacien ];
> +  };

```suggestion
  meta = with lib; {
    description = "100% pure-Fish test runner";
    homepage = "https://github.com/jorgebucaran/fishtape";
    license = licenses.mit;
    maintainers = with maintainers; [ pacien ];
  };
```
