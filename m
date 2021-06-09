From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: init at beta 1
Date: Wed, 09 Jun 2021 02:47:18 +0000
Message-ID: <125456.rc647925835@nixpkgs.nixlore.dev>
In-Reply-To: <125456.rc644692294@nixpkgs.nixlore.dev>
References: <125456@nixpkgs.nixlore.dev> <125456.rc644692294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125456#discussion_r647925835
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19636,6 +19636,7 @@ in
>      postgresql_11

@risicle is right. 
These versions are still widely used in production, we can't drop them so lightly
