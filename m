From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: init at 18.2.7
Date: Wed, 26 Apr 2023 18:32:05 +0000
Message-ID: <226957.rc1178252519@nixpkgs.nixlore.dev>
In-Reply-To: <226957.patch.321bf53e32b2@nixpkgs.nixlore.dev>
References: <226957@nixpkgs.nixlore.dev> <226957.patch.321bf53e32b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226957#discussion_r1178252519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chef-cli/default.nix b/pkgs/tools/misc/chef-cli/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  passthru.updateScript = bundlerUpdateScript "chef-cli";
> +
> +  meta = with lib; {
> +    description = "The Chef Infra Client is a powerful agent that applies your configurations on remote Linux, macOS, Windows and cloud-based systems";
> +    homepage = "https://chef.io/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ dylanmtaylor ];
> +    platforms = platforms.unix;

```suggestion
```
