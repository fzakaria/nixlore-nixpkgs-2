From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 10:42:52 +0000
Message-ID: <203433.rc1051574163@nixpkgs.nixlore.dev>
In-Reply-To: <203433.r1221994185@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.r1221994185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1051574163
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -25,6 +25,11 @@ in mkLicense lset) ({
>     * add it to this list. The URL mentioned above is a good source for inspiration.
>     */
>  
> +  adHoc = {
> +    spdxId = "ad-hoc";

That's not a valid SPDX identifier. Please remove this and use `licenses.free` instead.
