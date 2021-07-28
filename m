From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Wed, 28 Jul 2021 23:08:51 +0000
Message-ID: <131791.c888677907@nixpkgs.nixlore.dev>
In-Reply-To: <131791@nixpkgs.nixlore.dev>
References: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791#issuecomment-888677907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be that libproc.h should be a part of the `xnu` package, but for some reason at the time the only usable version of it was in the `sdk`.
