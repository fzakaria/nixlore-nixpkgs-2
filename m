From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmlsec does not build on macOS anymore after update to 1.2.30
Date: Thu, 22 Oct 2020 04:06:28 +0000
Message-ID: <101276.c714208555@nixpkgs.nixlore.dev>
In-Reply-To: <101276@nixpkgs.nixlore.dev>
References: <101276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101276#issuecomment-714208555
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, without ofborg, does that mean binary packages won't be generated on Darwin? Or was that used for testing?

ofborg is just for continuous integration. Hydra is still able to build the package set.
