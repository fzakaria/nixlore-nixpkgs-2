From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: Disable stackprotector on aarch64-darwin
Date: Mon, 04 Apr 2022 04:39:45 +0000
Message-ID: <165765.c1087108593@nixpkgs.nixlore.dev>
In-Reply-To: <165765@nixpkgs.nixlore.dev>
References: <165765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165765#issuecomment-1087108593
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an M1 so hard to test this, strikes me as perhaps something that should be fixed in stdenv rather than here if M1s just don't work with the stack protector? Also bit surprised nloptr requires additional requirements, the builds for aarch64-linux and x86_64-linux are fine without.
