From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Fri, 19 Jun 2020 06:34:20 +0000
Message-ID: <89454.c646462792@nixpkgs.nixlore.dev>
In-Reply-To: <89454@nixpkgs.nixlore.dev>
References: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454#issuecomment-646462792
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should keep in support for `modSha256` so people can add both checksums in packages they want to build for 20.03 and master.

In #90217 I've cherry picked the `vendorSha256` changes (without the warning) so they can be used on 20.03.
