From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: cleanup
Date: Tue, 09 Feb 2021 10:10:52 +0000
Message-ID: <112299.rc572754140@nixpkgs.nixlore.dev>
In-Reply-To: <112299.rc572178593@nixpkgs.nixlore.dev>
References: <112299@nixpkgs.nixlore.dev> <112299.rc572178593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112299#discussion_r572754140
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21670,11 +21670,6 @@ in
>      patches = config.dwm.patches or [];

I think we can keep it here for backwards compatibility. Long-term we hopefully get a better nix interface for expressing packages overrides.
