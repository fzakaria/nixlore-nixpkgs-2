From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Fri, 19 Jun 2020 06:26:41 +0000
Message-ID: <89454.c646460101@nixpkgs.nixlore.dev>
In-Reply-To: <89454@nixpkgs.nixlore.dev>
References: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454#issuecomment-646460101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. I think we should keep in support for `modSha256` so people can add both checksums in packages they want to build for 20.03 and master. This makes transition easier. I have seen this scheme in NUR. Most people that are currently on master also should have migrated to `vendorSha256` by now.
