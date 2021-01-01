From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Fri, 01 Jan 2021 01:51:52 +0000
Message-ID: <107937.rc550718014@nixpkgs.nixlore.dev>
In-Reply-To: <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev> <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r550718014
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9571,6 +9571,13 @@ in
>      buildPackages = buildPackages // { stdenv = gcc8Stdenv; };
>    });

Can you add `buildGo116{Module,Package}` please?
