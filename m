From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: remove git from nativeBuildInputs
Date: Mon, 26 Dec 2022 06:10:58 +0000
Message-ID: <206195.c1364923573@nixpkgs.nixlore.dev>
In-Reply-To: <206195@nixpkgs.nixlore.dev>
References: <206195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206195#issuecomment-1364923573
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cacert` seems like a bit of a mess as it's used here and it's wrapped by `cargo`, need to be sure before making any changes to it.

Removing `git` seems fine so I've cherry picked that to another PR that can be merged now and I'll follow up on the `cacert` changes in a couple of weeks.

https://github.com/NixOS/nixpkgs/pull/207804
