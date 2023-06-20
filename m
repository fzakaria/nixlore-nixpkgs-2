From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kernel config wibbling
Date: Tue, 20 Jun 2023 12:22:58 +0000
Message-ID: <238751.rc1235186943@nixpkgs.nixlore.dev>
In-Reply-To: <238751.patch.23f23b5603ff@nixpkgs.nixlore.dev>
References: <238751@nixpkgs.nixlore.dev> <238751.patch.23f23b5603ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238751#discussion_r1235186943
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -617,6 +642,11 @@ let
>        RING_BUFFER_BENCHMARK = no;
>      };
>  
> +    perf = {
> +      # enable AMD Zen branch sampling if available
> +      PERF_EVENTS_AMD_BRS       = (option yes);

```suggestion
      PERF_EVENTS_AMD_BRS       = option yes;
```
