From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 13 Dec 2022 22:15:11 +0000
Message-ID: <197613.rc1047806770@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1047806770
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +      Offload your team's development from local workstations to cloud servers.
> +      Onboard developers in minutes. Build, test and compile at the speed of the cloud.
> +      Keep your source code and data behind your firewall.
> +    '';
>      license = licenses.agpl3;
> -    maintainers = with maintainers; [ urandom ];
> +    homepage = "https://coder.com/";
> +    maintainers = with maintainers; [ shyim ghuntley urandom ];

nit
```suggestion
    maintainers = with maintainers; [ ghuntley shyim urandom ];
```
