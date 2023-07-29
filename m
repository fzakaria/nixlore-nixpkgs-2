From: "talksik" <talksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] gst_all_1.gst-plugins-good: add missing deps for qt5Support
Date: Sat, 29 Jul 2023 21:00:54 +0000
Message-ID: <176354.c1656892891@nixpkgs.nixlore.dev>
In-Reply-To: <176354@nixpkgs.nixlore.dev>
References: <176354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176354#issuecomment-1656892891
X-GitHub-Login: talksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: got it, wowza, nix is powerful. need to read on it from the ground up: 

[See example here.](https://github.com/NixOS/nixpkgs/blob/73f4e9202c3f69fcfa46beaed39b060e1b9d897c/pkgs/applications/science/robotics/qgroundcontrol/default.nix#L17C5-L17C55)
```
    (gst-plugins-good.override { qt5Support = true; })
```
