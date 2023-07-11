From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Tue, 11 Jul 2023 12:38:04 +0000
Message-ID: <239378.rc1259673579@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1259673579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    # Linux
> +    "aarch64-linux" = "sha256-KCvztarM9Y3ul+dQD8yscZ9or79tChi6SOvv7SQc0w8=";
> +    "x86_64-linux" = "sha256-DGueeBc2tFm94cI+TlbjFVxCCrGljaJGIFInXt9Dnp0=";
> +    "i686-linux" = "sha256-5P7zu1P6SBazJV5DVEVim6mqhFOW0FNXy3MUhjqZ5eA=";
> +    # Darwin
> +    "aarch64-darwin" = "sha256-NYj/9rhMglDtgnQVKRAL96q0SXlDzd+3km5G2mpctIE=";
> +    "x86_64-darwin" = "sha256-J7rAxUEw50bsWb9lCxKWraH+d1WnH/fWcsOQ1RkuJ0s=";
> +    # Windows

```suggestion
    "aarch64-linux" = "sha256-KCvztarM9Y3ul+dQD8yscZ9or79tChi6SOvv7SQc0w8=";
    "x86_64-linux" = "sha256-DGueeBc2tFm94cI+TlbjFVxCCrGljaJGIFInXt9Dnp0=";
    "i686-linux" = "sha256-5P7zu1P6SBazJV5DVEVim6mqhFOW0FNXy3MUhjqZ5eA=";
    "aarch64-darwin" = "sha256-NYj/9rhMglDtgnQVKRAL96q0SXlDzd+3km5G2mpctIE=";
    "x86_64-darwin" = "sha256-J7rAxUEw50bsWb9lCxKWraH+d1WnH/fWcsOQ1RkuJ0s=";
```
