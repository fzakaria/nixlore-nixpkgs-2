From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add required argv0 to wrapper.
Date: Wed, 24 Aug 2022 12:17:44 +0000
Message-ID: <188108.c1225643623@nixpkgs.nixlore.dev>
In-Reply-To: <188108@nixpkgs.nixlore.dev>
References: <188108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188108#issuecomment-1225643623
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With more testing it seems this isn't generally working in Linux cases where `/proc/self/exe` can be read. I'll close this PR and see if I can come up with something better.
