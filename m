From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycapnp broken on master (and hydra)
Date: Sat, 30 Apr 2022 03:33:36 +0000
Message-ID: <170796.c1113903686@nixpkgs.nixlore.dev>
In-Reply-To: <170796@nixpkgs.nixlore.dev>
References: <170796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170796#issuecomment-1113903686
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, okay well progress.  30b30332967dc5caadd84c3d5930221e5c7813d6 broke it, reverting this fixes the build here.

Not sure why this is, or why that didn't break when the commit was made, but at least it's a start.

@SuperSandro2000 can you take a look, or any guess? Thanks!
