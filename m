From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: init 0.5.0
Date: Mon, 27 Dec 2021 12:40:56 +0000
Message-ID: <151216.rc775483004@nixpkgs.nixlore.dev>
In-Reply-To: <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
References: <151216@nixpkgs.nixlore.dev> <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151216#discussion_r775483004
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
> @@ -0,0 +1,30 @@
> [...]
> +    poetry
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/siddhantgoel/beancount-ing-diba";
> +    description = "Beancount Importers for ING-DiBa (Germany) CSV Exports";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ matthiasbeyer ];

```suggestion
    maintainers = with maintainers; [ matthiasbeyer ];
```
