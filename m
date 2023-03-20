From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcli: init at 0.0.41
Date: Mon, 20 Mar 2023 00:15:01 +0000
Message-ID: <216043.rc1141509153@nixpkgs.nixlore.dev>
In-Reply-To: <216043.patch.00b5e39534f0@nixpkgs.nixlore.dev>
References: <216043@nixpkgs.nixlore.dev> <216043.patch.00b5e39534f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216043#discussion_r1141509153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jcli/default.nix b/pkgs/development/tools/misc/jcli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Jenkins CLI allows you to manage your Jenkins in an easy way";
> +    homepage = "https://jcli.jenkins-zh.cn/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sikmir ];
> +    platforms = platforms.unix;

```suggestion
```
that is the default for buildGoModule
