From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.11] python38: 3.8.12 -> 3.8.13; python37: 3.7.12 -> 3.7.13
Date: Fri, 18 Mar 2022 00:04:09 +0000
Message-ID: <164540.rc829600768@nixpkgs.nixlore.dev>
In-Reply-To: <164540.patch.0b802a8915c3@nixpkgs.nixlore.dev>
References: <164540@nixpkgs.nixlore.dev> <164540.patch.0b802a8915c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164540#discussion_r829600768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -119,15 +119,6 @@ with pkgs;
> [...]
> -      sourceVersion = {
> -        major = "3";
> -        minor = "8";
> -        patch = "12";
> -        suffix = "";
> -      };
> -      sha256 = "1si8hw2xpagh4iji89zdx69p3dv5mjqwwbx2x2sl6lrp41jaglxi";
> -    };

Ah wait. When do we remove versions from the sources attrset again? Isn't this where we track the two currently supported ones? I don't know where they are referenced.
