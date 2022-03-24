From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 24 Mar 2022 20:57:44 +0000
Message-ID: <135789.c1078279670@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-1078279670
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created a PR to bump the version. 811 will work afterward. https://github.com/NixOS/nixpkgs/pull/165695

Newer debs will not work with the older package, and Cisco doesn't let you download older debs, so renaming the file is a dead end in this case.

If you need to get it running in a hurry, you could always go searching in places like archive.org for the old version, since the deb is checked for validity by Nix.
