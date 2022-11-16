From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moar: init at 1.10.0
Date: Wed, 16 Nov 2022 08:27:04 +0000
Message-ID: <201280.rc1023669109@nixpkgs.nixlore.dev>
In-Reply-To: <201280.patch.62b78d1eade0@nixpkgs.nixlore.dev>
References: <201280@nixpkgs.nixlore.dev> <201280.patch.62b78d1eade0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201280#discussion_r1023669109
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -154,6 +154,11 @@ in mkLicense lset) ({
>      fullName = "BSD-2-Clause Plus Patent License";
>    };
>  
> +  bsd2WithViews = {
> +    spdxId = "BSD-2-Clause-Views";
> +    fullName = "BSD 2-Clause with views sentence";

Both look correct to me
