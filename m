From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ignore] formatting rebuild count test
Date: Sat, 20 Nov 2021 21:03:29 +0000
Message-ID: <146798.c974710993@nixpkgs.nixlore.dev>
In-Reply-To: <146798@nixpkgs.nixlore.dev>
References: <146798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146798#issuecomment-974710993
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small performance regression https://github.com/NixOS/nixpkgs/pull/146798/checks?check_run_id=4275132030 (1.43%). Don't know how exact this is or if this is within the margin of error. But as the line count increased quite a bit I think this is realistic.
If I understand https://gist.github.com/GrahamcOfBorg/ad0f2b958039c5b702feeaadd1142f56 correctly the rebuilds are not that bad (I think expected even).
