From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssdfs-utils: init at 4.27
Date: Tue, 23 May 2023 11:40:00 +0000
Message-ID: <233413.rc1202145710@nixpkgs.nixlore.dev>
In-Reply-To: <233413.rc1201948077@nixpkgs.nixlore.dev>
References: <233413@nixpkgs.nixlore.dev> <233413.rc1201948077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233413#discussion_r1202145710
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ssdfs-utils/default.nix b/pkgs/tools/filesystems/ssdfs-utils/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "dubeyko";
> +    repo = "ssdfs-tools";
> +    rev = "0a3ca85b454e56cf2422f33663639ad13fc792dd";
> +    hash = "sha256-pzpwbvo0BR4fG6Cnxb9GdH/UZlJ6C5am7TULSLEzdvI=";
> +  };
> +
> +  buildInputs = [
> +    autoreconfHook

Thank you for the excellent review and helpful explanations.
