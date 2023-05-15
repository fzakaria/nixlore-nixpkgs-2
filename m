From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Osmocom: network in the box
Date: Mon, 15 May 2023 12:57:44 +0000
Message-ID: <227131.c1547811990@nixpkgs.nixlore.dev>
In-Reply-To: <227131@nixpkgs.nixlore.dev>
References: <227131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227131#issuecomment-1547811990
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah we broke nixpkgs eval, the conflict actually comes from this PR already packaging some of the libs and causing a conflict: https://github.com/NixOS/nixpkgs/pull/229369
