From: "tdillenburg" <tdillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Sun, 17 Oct 2021 04:48:31 +0000
Message-ID: <141497.rc730352840@nixpkgs.nixlore.dev>
In-Reply-To: <141497.rc728067811@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.rc728067811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r730352840
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27659,6 +27659,8 @@ with pkgs;
>  
>    sxiv = callPackage ../applications/graphics/sxiv { };

I believe we can opt for an alias, as the developer mentions in [7cce7ea](https://github.com/nsxiv/nsxiv/commit/7cce7ea857321c854fc9e061edee3a32f4831d18#diff-eca12c0a30e25b4b46522ebf89465a03ba72a03f540796c979137931d8f92055R10-R11) that the project intends to keep backwards compatibility.

edit: grammar
