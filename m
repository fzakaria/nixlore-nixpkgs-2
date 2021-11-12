From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acl2 build fails on macOS
Date: Fri, 12 Nov 2021 01:56:41 +0000
Message-ID: <145271.c966755723@nixpkgs.nixlore.dev>
In-Reply-To: <145271@nixpkgs.nixlore.dev>
References: <145271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145271#issuecomment-966755723
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.so` should be changed to a placeholder and then the placeholder should be replaced with `stdenv.hostPlatform.extensions.sharedLibrary`
