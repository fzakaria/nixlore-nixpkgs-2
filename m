From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Nix packages installed on Guix System fail to launch with an error referencing `GLIBC_PRIVATE`
Date: Wed, 04 May 2022 02:20:21 +0000
Message-ID: <171050.c1116870022@nixpkgs.nixlore.dev>
In-Reply-To: <171050@nixpkgs.nixlore.dev>
References: <171050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171050#issuecomment-1116870022
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You made a small typo, you have `lib` instead of `libc`. The error is saying that the file is not found
