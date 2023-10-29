From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sun, 29 Oct 2023 13:23:08 +0000
Message-ID: <257760.rc1375436862@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ea3a7c56fd07@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ea3a7c56fd07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1375436862
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,35 +1,49 @@
> [...]
> +  ];
>  
>    meta = with lib; {
>      description = "Get up and running with large language models locally";
>      homepage = "https://github.com/jmorganca/ollama";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ dit7ya ];
> +    maintainers = with maintainers; [ dit7ya elohmeier ];

```suggestion
    mainProgram = "ollama";
    maintainers = with maintainers; [ dit7ya elohmeier ];
```
