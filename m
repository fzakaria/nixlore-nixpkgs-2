From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OSX Cocoa application with go_1_{18,19} will failed
Date: Sat, 14 Jan 2023 02:48:49 +0000
Message-ID: <210558.c1382642348@nixpkgs.nixlore.dev>
In-Reply-To: <210558@nixpkgs.nixlore.dev>
References: <210558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210558#issuecomment-1382642348
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess some Apple frameworks from macOS 11 SDK were propagated from Go (https://github.com/NixOS/nixpkgs/pull/179622/commits/00336e25bd4dc552208bda65da776b72b4b10fd0), while x86_64-darwin still defaults to those from 10.12, so we got the SDKs mixed up.

This type of issue will not occur again once #101229 is resolved.
