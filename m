From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sat, 31 Dec 2022 11:37:34 +0000
Message-ID: <127902.c1368204247@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1368204247
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that approach is something we should strive for. It's impure which means we don't get any hydra builds. We need emacsMacport to be built by hydra because nativeComp needs like 15+ minutes on a reasonably fast machine.
