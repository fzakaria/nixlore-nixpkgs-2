From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Thu, 16 Dec 2021 18:40:26 +0000
Message-ID: <138386.c996079603@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-996079603
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another branch:

* Rebased onto fresh `nixos-unstable` (a2e281f5770247855b85d70c43454ba5bff34613)
* Uses `lib.versions` to generate the download URL
* Updated `meta.homepage` as the previous value is now a redirect to the new value
* Sandboxing settings are result of experimentation; this is now stated in the commit message
