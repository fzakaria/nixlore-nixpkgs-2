From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.10.2 -> 3.11.0
Date: Mon, 18 Jul 2022 18:33:37 +0000
Message-ID: <181988.c1188080473@nixpkgs.nixlore.dev>
In-Reply-To: <181988@nixpkgs.nixlore.dev>
References: <181988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181988#issuecomment-1188080473
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens on linux too. It appears to be an issue with shapely 1.8.x that they don't seem keen on addressing too carefully prior to the 2.0 release (https://github.com/shapely/shapely/issues/1207#issuecomment-1042286360). Could we perhaps disable tests for shapely given that it's going to fail its test suite going forward?
