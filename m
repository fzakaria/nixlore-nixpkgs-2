From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rav1e: error adding symbols: file format not recognized
Date: Thu, 08 Oct 2020 11:11:04 +0000
Message-ID: <100029.c705499745@nixpkgs.nixlore.dev>
In-Reply-To: <100029@nixpkgs.nixlore.dev>
References: <100029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100029#issuecomment-705499745
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that there is a bad interaction between cargo-c and cargo's LTO.
