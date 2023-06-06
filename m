From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.14.4 -> 1.16.1, python3Packages.python-ipware: init at 0.9.0, python3Packages.tika-client: init at 0.1.0
Date: Tue, 06 Jun 2023 00:07:50 +0000
Message-ID: <232210.rc1218730225@nixpkgs.nixlore.dev>
In-Reply-To: <232210.patch.4c9f1d74f3db@nixpkgs.nixlore.dev>
References: <232210@nixpkgs.nixlore.dev> <232210.patch.4c9f1d74f3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232210#discussion_r1218730225
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-7oTNFsLPhi+q4ZetX4+ubHXksfQLsTNXlEpdY93Co3M=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A python package for server applications to retrieve client's IP address";
> +    homepage = "https://github.com/un33k/python-ipware";
> +    changelog = "https://github.com/un33k/python-ipware/blob/v${version}/CHANGELOG.md";
> +

```suggestion
```
