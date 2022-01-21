From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukut: init at 0.11
Date: Fri, 21 Jan 2022 13:33:52 +0000
Message-ID: <155783.rc789660932@nixpkgs.nixlore.dev>
In-Reply-To: <155783.patch.7e1ed18419f1@nixpkgs.nixlore.dev>
References: <155783@nixpkgs.nixlore.dev> <155783.patch.7e1ed18419f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155783#discussion_r789660932
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    natsort
> +    pyperclip
> +    pyxdg
> +  ];
> +
> +  meta = with lib; {
> +    description = "Text user interface for buku bookmark manager";
> +    homepage = "https://github.com/peterjschroeder/bukut";

```suggestion
    homepage = "https://github.com/peterjschroeder/bukut";
    license = licenses.gpl3Only;
```
