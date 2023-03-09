From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Thu, 09 Mar 2023 20:12:46 +0000
Message-ID: <220357.c1462706039@nixpkgs.nixlore.dev>
In-Reply-To: <220357@nixpkgs.nixlore.dev>
References: <220357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220357#issuecomment-1462706039
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I was able to reproduce it. It happened while a Nixpkgs-review for that magma PR I linked earlier.

I suspect it has something to do with either my disabling `cudaForwardCompat` or restricting `cudaCapabilities`. Time to investigate 🕵️‍♂️
