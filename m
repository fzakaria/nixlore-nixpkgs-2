From: "rck" <rck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome keyboard selection misses "English (intl., with AltGr dead keys)"
Date: Wed, 06 Sep 2023 17:12:06 +0000
Message-ID: <253474.c1708787795@nixpkgs.nixlore.dev>
In-Reply-To: <253474@nixpkgs.nixlore.dev>
References: <253474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253474#issuecomment-1708787795
X-GitHub-Login: rck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it by setting it manually via `dconf-editor`. HTH if somebody has the same issue. Don't know if this is a NixOS issue or more likely a Gnome issue.
![image](https://github.com/NixOS/nixpkgs/assets/42089/c5e2d1aa-d897-48d1-89bb-ab77b6246702)
