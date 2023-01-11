From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin opensource packages are no longer available
Date: Wed, 11 Jan 2023 06:04:41 +0000
Message-ID: <201348.c1378279554@nixpkgs.nixlore.dev>
In-Reply-To: <201348@nixpkgs.nixlore.dev>
References: <201348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201348#issuecomment-1378279554
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not resolved for me, what I discovered is that building with certain flags on my macOS box caused it to requires different dependencies. Once I eliminated that, it didn't need the dependencies which led to the missing artifacts.
