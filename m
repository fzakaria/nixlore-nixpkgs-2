From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Tue, 01 Jun 2021 17:38:55 +0000
Message-ID: <125113.c852319931@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-852319931
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a derivation [here](https://github.com/midchildan/nixpkgs/commit/cd7b02ad7227e06736c521c4fb4a234b991ced4f) that now manages to build and launch, but the resulting binary is slow and buggy with critical features like key input not working. My suspicion is that Nyxt currently only works with the XQuartz GTK backend, and it needs some fixing before it can work with the native Quartz backend.
