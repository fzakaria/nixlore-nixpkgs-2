From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coercer: init at 1.6
Date: Tue, 20 Sep 2022 07:26:23 +0000
Message-ID: <192023.rc974980242@nixpkgs.nixlore.dev>
In-Reply-To: <192023.patch.a18e1bba42c1@nixpkgs.nixlore.dev>
References: <192023@nixpkgs.nixlore.dev> <192023.patch.a18e1bba42c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192023#discussion_r974980242
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/coercer/default.nix b/pkgs/tools/security/coercer/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    impacket
> +  ];
> +
> +  pythonImportsCheck = [
> +    " coercer "

```suggestion
    "coercer"
```
