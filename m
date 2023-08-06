From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timelens: init at 0.1.1
Date: Sun, 06 Aug 2023 02:35:51 +0000
Message-ID: <247407.rc1285144436@nixpkgs.nixlore.dev>
In-Reply-To: <247407.patch.36a86c1fcf0e@nixpkgs.nixlore.dev>
References: <247407@nixpkgs.nixlore.dev> <247407.patch.36a86c1fcf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247407#discussion_r1285144436
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/timelens/default.nix b/pkgs/applications/video/timelens/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A open source project for creating visual timelines";
> +    homepage = "https://timelens.blinry.org";
> +    changelog = "https://github.com/timelens/timelens/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; [ gpl2Plus ];
> +    maintainers = with maintainers; [ janik ];
> +  };

```suggestion
  meta = {
    description = "A open source project for creating visual timelines";
    homepage = "https://timelens.blinry.org";
    changelog = "https://github.com/timelens/timelens/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ janik ];
  };
```
