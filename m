From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Tue, 10 Oct 2023 09:56:12 +0000
Message-ID: <260064.r1667093364@nixpkgs.nixlore.dev>
In-Reply-To: <260064@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#pullrequestreview-1667093364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure. Maybe the right solution is to call `.overrideAttrs` before turning it into an image?
