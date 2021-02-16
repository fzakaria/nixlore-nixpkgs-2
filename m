From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muso: init at 2.0.0
Date: Tue, 16 Feb 2021 10:12:17 +0000
Message-ID: <113289.rc576703055@nixpkgs.nixlore.dev>
In-Reply-To: <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
References: <113289@nixpkgs.nixlore.dev> <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113289#discussion_r576703055
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muso/default.nix b/pkgs/applications/audio/muso/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  cargoSha256 = "06jgk54r3f8gq6iylv5rgsawss3hc5kmvk02y4gl8iwfnw4xrvmg";
> +
> +  meta = with lib; {
> +    description = "An automatic music sorter (based on ID3 tags).";
> +    homepage = "https://github.com/quebin31/muso";
> +    license = with licenses; [ gpl3Only ];

The license seems to be [GPLv3+](https://github.com/quebin31/muso/blob/main/cli/error.rs#L5-L8).

```suggestion
    license = with licenses; [ gpl3Plus ];
```
