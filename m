From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-darwin
Date: Wed, 16 Jun 2021 06:57:53 +0000
Message-ID: <127038.c862102300@nixpkgs.nixlore.dev>
In-Reply-To: <127038@nixpkgs.nixlore.dev>
References: <127038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127038#issuecomment-862102300
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream version doesn't even have the linux aarch64 section which makes this patch necessary for us. I guess the fedora patches must be quite extensive. https://github.com/HDFGroup/hdf4/blob/master/hdf/src/hdfi.h
