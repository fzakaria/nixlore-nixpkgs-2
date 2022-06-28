From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klippy: 2022-03-14 -> 2022-06-18; drop python2
Date: Tue, 28 Jun 2022 14:44:48 +0000
Message-ID: <179330.rc908574728@nixpkgs.nixlore.dev>
In-Reply-To: <179330.rc907979037@nixpkgs.nixlore.dev>
References: <179330@nixpkgs.nixlore.dev> <179330.rc907979037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179330#discussion_r908574728
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -1,32 +1,35 @@
> [...]
>    };
>  
>    sourceRoot = "source/klippy";
>  
> -  # there is currently an attempt at moving it to Python 3, but it will remain
> -  # Python 2 for the foreseeable future.
> -  # c.f. https://github.com/KevinOConnor/klipper/pull/3278
> -  # NB: This is needed for the postBuild step

Oh, I'm sorry, I didn't express what I wanted well.

I just wanted `# NB: This is needed for the postBuild step` to remain, the rest of the comment can go.

My bad!
