From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: replace radare2+jq with readelf+awk+sha256sum
Date: Thu, 28 May 2020 19:46:00 +0000
Message-ID: <89122.c635557966@nixpkgs.nixlore.dev>
In-Reply-To: <89122@nixpkgs.nixlore.dev>
References: <89122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89122#issuecomment-635557966
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build some appimage packages from your code and I get `readelf: command not found`
I don't know why that would happen, since it looks like binutils is in the path for the appimage-exec.sh. Maybe it's called wrong or needs to be included as a input somewhere.

I'm just curious about the problem your solving, when would the existing radare based code fail? Would it happen from spaces in the name of the appimage or package name or something else?
