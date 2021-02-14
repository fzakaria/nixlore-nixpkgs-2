From: "lucashc" <lucashc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Short-timed periodic freezes in Firefox
Date: Sun, 14 Feb 2021 12:15:49 +0000
Message-ID: <106018.c778769516@nixpkgs.nixlore.dev>
In-Reply-To: <106018@nixpkgs.nixlore.dev>
References: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018#issuecomment-778769516
X-GitHub-Login: lucashc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this issue only happens in Gnome with GDM. In Plasma with SDDM this is no issue. 
In my situation it also happens on the settings page and when I open a new tab the search bar freezes. 
If it is useful, here is my config: [https://github.com/lucashc/nix-config](nix-config). 
I use the `firefox` package from the 20.09 branch of nixpkgs. 
I use `Mesa Intel(R) UHD Graphics 630 (CFL GT2) (0x3e9b)` on X11.
