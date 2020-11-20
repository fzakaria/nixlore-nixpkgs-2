From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 5.3.201
Date: Fri, 20 Nov 2020 23:12:51 +0000
Message-ID: <104396.rc528018689@nixpkgs.nixlore.dev>
In-Reply-To: <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev> <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396#discussion_r528018689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # Scripts/git-revision.sh
> +    rev = "179e457a5280566df65645b49bebf6b424c3f4ca";
> +    sha256 = "0n4s896m2zpbhj13iz77nv2686shwgrwbsdk36f3v84gqz44925s";
> +  };
> +
> +  patches = [
> +    ./patch-libr.h
> +    ./patch-LAudio.cpp

What are those patches doing and why are they required?
