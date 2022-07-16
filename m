From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: 20220308.1 -> 20220710
Date: Sat, 16 Jul 2022 16:29:44 +0000
Message-ID: <181741.rc922697448@nixpkgs.nixlore.dev>
In-Reply-To: <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
References: <181741@nixpkgs.nixlore.dev> <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181741#discussion_r922697448
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +
>    meta = with lib; {
>      description = "An implementation of endlessh exporting Prometheus metrics";
>      homepage = "https://github.com/shizunge/endlessh-go";
> +    changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${src-rev}";

```suggestion
    changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${src.rev}";
```
