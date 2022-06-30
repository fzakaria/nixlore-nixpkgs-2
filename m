From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Thu, 30 Jun 2022 22:03:58 +0000
Message-ID: <179732.rc911477290@nixpkgs.nixlore.dev>
In-Reply-To: <179732.patch.bf0608a64253@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.patch.bf0608a64253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911477290
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -55,6 +55,12 @@ in mkLicense lset) ({
>      fullName = "GNU Affero General Public License v3.0 or later";
>    };
>  
> +  aladdin = {

Maybe it's better to name it `afpl` as the Wikipedia [page](https://en.wikipedia.org/wiki/Aladdin_Free_Public_License) suggests?
