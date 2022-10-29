From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Sat, 29 Oct 2022 21:55:48 +0000
Message-ID: <179406.c1295994752@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1295994752
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on this on my branch https://github.com/risicle/nixpkgs/tree/ris-gdal-3.5 assuming you were otherwise occupied @dotlambda . Includes some fixes for macos, though my solution for some of the issues has been to just disable the format for macos due to the tests failing (these are formats we weren't building support for before)
