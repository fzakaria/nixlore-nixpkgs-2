From: "Azd325" <Azd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gex: 0.4.0 -> 0.5.0
Date: Tue, 11 Jul 2023 15:31:58 +0000
Message-ID: <242765.rc1259914673@nixpkgs.nixlore.dev>
In-Reply-To: <242765.rc1259898131@nixpkgs.nixlore.dev>
References: <242765@nixpkgs.nixlore.dev> <242765.rc1259898131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242765#discussion_r1259914673
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -8,24 +8,25 @@
> [...]
>  
>    meta = with lib; {
>      description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
>      homepage = "https://github.com/Piturnah/gex";
> +    changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
>      license = with licenses; [ asl20 /* or */ mit ];
> -    maintainers = with maintainers; [ azd325 Br1ght0ne ];
> +    maintainers = with maintainers; [ azd325 Br1ght0ne evanrichter ];

Maybe we can add Piturnah then here directly too. Then we can also close this PR https://github.com/NixOS/nixpkgs/pull/241326
