From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 04:29:25 +0000
Message-ID: <245826.c1654984124@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1654984124
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy  The primary motivation would be for open-source projects, such as macOS desktop apps, that use the Xcode build system. Currently there's no way to build them from source and we have to package binary releases. I definitely agree that it doesn't feel great to pull in _20GB_ of binary blobs just for glorified `make`. I think if a modern evolution of `xcbuild` turns up that would be incredible, but right now I'm not seeing a way for nixpkgs to build a sizeable ecosystem of tools from source :(
