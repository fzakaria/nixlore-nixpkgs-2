From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: bootstrap headless variant with headless openjdk
Date: Thu, 02 Feb 2023 03:34:03 +0000
Message-ID: <213812.r1280231363@nixpkgs.nixlore.dev>
In-Reply-To: <213812@nixpkgs.nixlore.dev>
References: <213812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213812#pullrequestreview-1280231363
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bootstrap should be headless regardless of whether the end result is headless.
That way we may need only half the number of bootstrap jdks.
