From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-formatter: init at 0.2.1
Date: Sun, 09 Jan 2022 07:28:21 +0000
Message-ID: <154110.rc780744673@nixpkgs.nixlore.dev>
In-Reply-To: <154110.patch.1ed1e00d2be9@nixpkgs.nixlore.dev>
References: <154110@nixpkgs.nixlore.dev> <154110.patch.1ed1e00d2be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154110#discussion_r780744673
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/commit-formatter/default.nix b/pkgs/applications/version-management/commit-formatter/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "AeHQCoP1HOftlOt/Yala3AXocMlwwIXIO2i1AsFSvGQ=";
> +
> +  meta = with lib; {
> +    description = "A CLI tool to help you write git commit ";
> +    homepage = "https://github.com/Eliot00/commit-formatter";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ elliot ];

```suggestion
    maintainers = with maintainers; [ elliot ];
```
