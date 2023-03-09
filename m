From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix extension for Windows binaries
Date: Thu, 09 Mar 2023 08:35:52 +0000
Message-ID: <220278.c1461565067@nixpkgs.nixlore.dev>
In-Reply-To: <220278@nixpkgs.nixlore.dev>
References: <220278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220278#issuecomment-1461565067
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `MZ` _is_ the PE (well, technically DOS executable stub) magic.
