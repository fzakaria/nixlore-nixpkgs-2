From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Tue, 12 Apr 2022 18:17:04 +0000
Message-ID: <165324.c1097042125@nixpkgs.nixlore.dev>
In-Reply-To: <165324@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#issuecomment-1097042125
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I had to further adjust the `patchShebangs` checks to expand to all the new directories, which I think fixed the build. I fired up QGIS and tried running a few GRASS algorithms through its built-in integration and correct results are passing through, so I think this looks ready.
