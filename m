From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Fri, 08 Jul 2022 15:41:16 +0000
Message-ID: <180724.rc916937797@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r916937797
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
> @@ -0,0 +1,30 @@
> [...]
> +    happy-eyeballs
> +    cmdliner
> +    duration
> +    dns-client
> +    domain-name
> +    ipaddr
> +    fmt
> +    logs

```suggestion
    dns-client
    logs
```

"domain-name duration fmt ipaddr logs" is being propagated by "happy-eyeballs".
