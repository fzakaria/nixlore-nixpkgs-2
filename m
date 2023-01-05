From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Thu, 05 Jan 2023 09:24:10 +0000
Message-ID: <209008.c1371971554@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#issuecomment-1371971554
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless someone has a strong opinion to the contrary

Provide a symlink in `postInstall` to support both?
