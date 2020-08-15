From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: Only chmod/chown certificate files when changed.
Date: Sat, 15 Aug 2020 14:49:28 +0000
Message-ID: <95498.c674407276@nixpkgs.nixlore.dev>
In-Reply-To: <95498@nixpkgs.nixlore.dev>
References: <95498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95498#issuecomment-674407276
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now of the opinion that this is a bad way to fix this since it leads to a lot of unnecessary file changes. A better PR is incoming.
