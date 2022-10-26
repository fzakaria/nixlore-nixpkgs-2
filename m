From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Wed, 26 Oct 2022 23:09:24 +0000
Message-ID: <195197.rc1006261589@nixpkgs.nixlore.dev>
In-Reply-To: <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r1006261589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://launchpad.net/${pname}/";
> +    description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
> +    maintainers = with maintainers; [ abbradar ];
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
```
already defaults to linux and darwin
