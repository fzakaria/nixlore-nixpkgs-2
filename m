From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Sun, 21 Aug 2022 22:46:37 +0000
Message-ID: <187791.c1221635146@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1221635146
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I tried that, and while it did change the contents, it still doesn't work. 
Giving it `  mesa = pkgs.mesa.override { galliumDrivers = [ "zink" "r600" "swrast" "nouveau" "i915" "iris" "auto" ]; };` and setting `hardware.opengl.package = mesa` (and the same for 32 bit (32 bit mesa package with the same override)) Leaves me with only these:
![Screenshot from 2022-08-21 18-46-08](https://user-images.githubusercontent.com/3945538/185814013-781d564c-f7e5-4add-a3f6-622a92e2837f.png)

(It's missing at least zink and r600)
