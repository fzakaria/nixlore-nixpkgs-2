From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Mon, 03 Jul 2023 08:39:55 +0000
Message-ID: <238440.c1617637208@nixpkgs.nixlore.dev>
In-Reply-To: <238440@nixpkgs.nixlore.dev>
References: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440#issuecomment-1617637208
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I'd pretty sure, that problematic dependencies -- is a gtk4 `propagatedBuildInputs`.  (I tried to build package which depends on gtk4 only, and it have same issue, so we can exclude libadwaita). So probably is a generic gtk4 problem, and we need mention anyone from gnome' team
