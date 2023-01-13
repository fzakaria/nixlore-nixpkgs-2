From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: use dontUnpack instead of no-op phase
Date: Fri, 13 Jan 2023 15:35:58 +0000
Message-ID: <196334.c1382026958@nixpkgs.nixlore.dev>
In-Reply-To: <196334@nixpkgs.nixlore.dev>
References: <196334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196334#issuecomment-1382026958
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not wrong, but I am in general wary of referring to `targetPackages` when it is not strictly necessary? Even if this doesn't cause splicing issues today, it could down the road if e.g. if things in the bootstrap are made to use `pkg-config` instead of ad-hoc methods.
