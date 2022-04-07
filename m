From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: Patch HTTP request smuggling issue
Date: Thu, 07 Apr 2022 20:05:58 +0000
Message-ID: <167415.r935618632@nixpkgs.nixlore.dev>
In-Reply-To: <167415@nixpkgs.nixlore.dev>
References: <167415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167415#pullrequestreview-935618632
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Note the conditional `patchPhase` means the build only tries to apply this on non-linux, where it appears to not apply due to missing `src/twisted/web/newsfragments` files.
