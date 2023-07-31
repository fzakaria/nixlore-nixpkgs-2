From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Mon, 31 Jul 2023 07:52:29 +0000
Message-ID: <245826.c1657856264@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1657856264
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `xcodebuild` available as a sort of escape-hatch would be nice, maybe it should be an external (to Nixpkgs) project first?

Are there any lessons we can take from Firefox and Chrome's build systems? I assume they're very tailored to their respective codebases and not using an xcbuild-replacement utility of sorts?
