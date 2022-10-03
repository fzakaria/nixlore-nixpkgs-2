From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elektroid: init at 2.1
Date: Mon, 03 Oct 2022 07:56:16 +0000
Message-ID: <194130.rc985481013@nixpkgs.nixlore.dev>
In-Reply-To: <194130.patch.544812f6bbb2@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev> <194130.patch.544812f6bbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130#discussion_r985481013
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libzip
> +  ];
> +
> +  meta = with lib; {
> +    description = "Transfer application for Elektron devices";
> +    homepage = "https://github.com/dagargo/elektroid";
> +    maintainers = with maintainers; [ dag-h ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
