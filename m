From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: init at 1.0.1
Date: Wed, 22 Jul 2020 07:32:24 +0000
Message-ID: <93622.rc458592268@nixpkgs.nixlore.dev>
In-Reply-To: <93622.patch.eaf27b316e17@nixpkgs.nixlore.dev>
References: <93622@nixpkgs.nixlore.dev> <93622.patch.eaf27b316e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93622#discussion_r458592268
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    repo = "news_flash_gtk";
> +    rev = version;
> +    sha256 = "1y2jj3z08m29s6ggl8q270mqnvdwibs0f2kxybqhi8mya5pyw902";
> +  };
> +
> +  cargoPatches = [
> +    ./cargo.lock.patch
> +  ];

Could you open an issue upstream asking if they could add a lock file and add a comment here with a link to the issue?
