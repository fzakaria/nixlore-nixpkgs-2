From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 03:41:19 +0000
Message-ID: <142789.rc735237178@nixpkgs.nixlore.dev>
In-Reply-To: <142789.r787627202@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev> <142789.r787627202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#discussion_r735237178
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +      sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
> +    };
> +
> +  meta = with lib; {
> +    description = "Push and pull from a Git server using Mercurial";
> +    homepage = "http://hg-git.github.com/";
> +    maintainers = with maintainers; [ koral ];
> +    license = licenses.gpl2;

There is no indication about `GPLv2+`. For me it looks like `gpl2Only`.

```suggestion
    license = licenses.gpl2Only;
```
