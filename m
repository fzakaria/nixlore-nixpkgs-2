From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 16:16:38 +0000
Message-ID: <166504.c1084802506@nixpkgs.nixlore.dev>
In-Reply-To: <166504@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#issuecomment-1084802506
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth turning `strictDeps` on risks further breakage on native -> native compilation, and I can't necessarily test every package I'm changing here because I don't have a beefy `x86_64-linux` machine ATM.
