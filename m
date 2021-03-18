From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 5.0.4 -> 5.1.1
Date: Thu, 18 Mar 2021 09:53:02 +0000
Message-ID: <114014.c801784247@nixpkgs.nixlore.dev>
In-Reply-To: <114014@nixpkgs.nixlore.dev>
References: <114014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114014#issuecomment-801784247
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated and rebased this pull request for PlatformIO's latest release 5.1.1. This introduced a new dependency, ajsonrpc, for which I created another PR #116727. However, to make this changes work, the starlette package update needs to be merged first, #112701.

I have successfully tested this package with those two changes applied locally.
