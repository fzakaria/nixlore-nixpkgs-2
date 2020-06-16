From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Tue, 16 Jun 2020 07:40:24 +0000
Message-ID: <89454.c644591701@nixpkgs.nixlore.dev>
In-Reply-To: <89454@nixpkgs.nixlore.dev>
References: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454#issuecomment-644591701
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the explicit variant better. Most of the time one has to set `vendorSha256` and not setting it might lead to harder to understand errors.
If it is missing however one will look up in the documentation what this checksum is about.
