From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 02:18:12 +0000
Message-ID: <212755.rc1088530422@nixpkgs.nixlore.dev>
In-Reply-To: <212755.r1272051964@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.r1272051964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1088530422
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -828,6 +828,11 @@ in mkLicense lset) ({
>      fullName = "Qhull License";
>    };
>  
> +  quantlib = {

You can use `bsd2Clause` instead.
