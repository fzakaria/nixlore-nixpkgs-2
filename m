From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Tue, 05 Nov 2024 14:47:00 +0000
Message-ID: <250020.rc1829486965@nixpkgs.nixlore.dev>
In-Reply-To: <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1829486965
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Decentralized and portable C/C++ package manager";
> +    homepage = "https://conan.io";
> +    changelog = "https://github.com/conan-io/conan/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kuznetsss ];

```suggestion
  meta = {
    description = "Decentralized and portable C/C++ package manager";
    homepage = "https://conan.io";
    changelog = "https://github.com/conan-io/conan/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with maintainers; [ kuznetsss ];
```
