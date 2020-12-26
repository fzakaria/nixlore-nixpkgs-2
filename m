From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monsoon: init at 0.6.0
Date: Sat, 26 Dec 2020 19:52:21 +0000
Message-ID: <107640.rc549025480@nixpkgs.nixlore.dev>
In-Reply-To: <107640.patch.27dd0ce37eb5@nixpkgs.nixlore.dev>
References: <107640@nixpkgs.nixlore.dev> <107640.patch.27dd0ce37eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107640#discussion_r549025480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/monsoon/default.nix b/pkgs/tools/security/monsoon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +      A fast HTTP enumerator that allows you to execute a large number of HTTP
> +      requests, filter the responses and display them in real-time.
> +    '';
> +    homepage = "https://github.com/RedTeamPentesting/monsoon";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fab ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

This is set by buildGoModule.
