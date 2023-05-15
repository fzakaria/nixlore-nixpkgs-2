From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Mon, 15 May 2023 12:31:36 +0000
Message-ID: <231062.c1547776753@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1547776753
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bobvanderlinden I can help with darwin builds.
> 
> This patch makes it buildable on darwin: [knl@4dfe7e3](https://github.com/knl/nixpkgs/commit/4dfe7e345183a356875fcd85fc796b75a709a89e) -- `espanso-modulo/build.rs` is insidious and it fetches wxgtk to build on macos. I had to patch it to use nixpkgs provided wxgtk.

I spoke a bit too soon. This gives an executable on darwin, but the Application crashes when ran from Finder. I'm looking at to how to fix the crash.
