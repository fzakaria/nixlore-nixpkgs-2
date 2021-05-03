From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fixes for cross-compilation
Date: Mon, 03 May 2021 20:29:03 +0000
Message-ID: <121450.c831513859@nixpkgs.nixlore.dev>
In-Reply-To: <121450@nixpkgs.nixlore.dev>
References: <121450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121450#issuecomment-831513859
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, seems like a good idea. Set strictDeps for both `runCommand` invocations, fixing the other one to use `nativeBuildInputs` too.
