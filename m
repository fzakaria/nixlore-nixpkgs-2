From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Thu, 26 Jan 2023 13:49:23 +0000
Message-ID: <212282.c1405032211@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1405032211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want json, the file can be converted and loaded with some functions. The package set and the generated tests are useful components of the json solution as well.
The tester can be extracted into a `pkgs.testers` tester if you're concerned about passthru `tests`. I've already removed the zlib example.
