From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Mon, 23 Aug 2021 14:14:44 +0000
Message-ID: <135340.c903813204@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-903813204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay. It's time to open a sprint for them!

I fixed them already by including all outputs in the wrapper. Not ideal but most packages probably expect the extra things the wrapper does. We could also add extra outputs for the wrapper but I would rather know which packages don't need the wrapper and use the unwrapped version in them.
