From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neil: init at 0.0.13
Date: Fri, 01 Oct 2021 13:43:50 +0000
Message-ID: <139883.rc720259400@nixpkgs.nixlore.dev>
In-Reply-To: <139883.patch.1d5d0bb97ff8@nixpkgs.nixlore.dev>
References: <139883@nixpkgs.nixlore.dev> <139883.patch.1d5d0bb97ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139883#discussion_r720259400
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/neil/default.nix b/pkgs/development/tools/neil/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/babashka/neil";
> +    description = "A CLI to add common aliases and features to deps.edn-based projects";
> +    license = licenses.epl10;
> +    platforms = babashka.meta.platforms;
> +    maintainers = [ maintainers.jlesquembre ];

```suggestion
    maintainers = with maintainers; [ jlesquembre ];
```
