From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Thu, 02 Feb 2023 18:33:48 +0000
Message-ID: <211526.r1281658366@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#pullrequestreview-1281658366
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the patch pkgs/development/tools/build-managers/gprbuild/darwin-dylib-install-name.patch and confirmed with `otool -lL` it does fix the running problem. I don't see where the second patch is needed.
