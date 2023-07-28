From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 06:31:29 +0000
Message-ID: <245826.c1655107793@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1655107793
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think getting `xcodebuild` to with with a nixpkgs toolchain would be an interesting problem to work on, and it makes sense for compiling packages in nixpkgs. Assuming (based on very cursory research) that it works, you'd at least need to get the `xcodebuild` binary into hydra.
