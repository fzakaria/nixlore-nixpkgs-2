From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 03:25:33 +0000
Message-ID: <179732.rc911585848@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911477290@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911477290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911585848
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -55,6 +55,12 @@ in mkLicense lset) ({
>      fullName = "GNU Affero General Public License v3.0 or later";
>    };
>  
> +  aladdin = {

I thought about that but https://spdx.org/licenses/ shows that the SPDX identifier as "Aladdin" which made more sense to match. With the Wiki mentioning that AFPL shouldn't be confused with AGPL, Aladdin disambiguates. Though I don't have a strong feeling either way.
