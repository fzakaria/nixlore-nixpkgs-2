From: "2Fast2BCn" <2Fast2BCn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torq: init at 0.16.9
Date: Wed, 18 Jan 2023 14:04:58 +0000
Message-ID: <211293.c1387126634@nixpkgs.nixlore.dev>
In-Reply-To: <211293@nixpkgs.nixlore.dev>
References: <211293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211293#issuecomment-1387126634
X-GitHub-Login: 2Fast2BCn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from Torq v0.16.15:
To get our version number in our distributed packages we migrated our version tracking to `go generate build/version.go`
I hope this doesn't cause problems for this integration.
If this integration uses docker images then our version should already be in that image.
If the integration builds Torq then please add `go generate build/version.go` before building.
