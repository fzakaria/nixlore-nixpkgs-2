From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polygon-cli: init at 1.1.11
Date: Sun, 11 Jun 2023 23:26:51 +0000
Message-ID: <237103.rc1225956238@nixpkgs.nixlore.dev>
In-Reply-To: <237103.patch.e514352ee58f@nixpkgs.nixlore.dev>
References: <237103@nixpkgs.nixlore.dev> <237103.patch.e514352ee58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237103#discussion_r1225956238
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/polygon-cli/default.nix b/pkgs/tools/networking/polygon-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command-line tool for polygon.codeforces.com";
> +    homepage = "https://github.com/kunyavskiy/polygon-cli";
> +    changelog = "https://github.com/kunyavskiy/polygon-cli/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ khaser ];
> +  };

```suggestion
  meta = {
    description = "Command-line tool for polygon.codeforces.com";
    homepage = "https://github.com/kunyavskiy/polygon-cli";
    changelog = "https://github.com/kunyavskiy/polygon-cli/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ khaser ];
  };
```
