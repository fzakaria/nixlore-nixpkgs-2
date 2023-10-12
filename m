From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux_xanmod, linux_xanmod_latest: cleanup extra config
Date: Thu, 12 Oct 2023 07:42:52 +0000
Message-ID: <255683.c1759099899@nixpkgs.nixlore.dev>
In-Reply-To: <255683@nixpkgs.nixlore.dev>
References: <255683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255683#issuecomment-1759099899
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry the reply slipped under my radar. Most of these look like generic options that, if at all, should be enabled in our common kernels, not specifically for xanmod.

@zzzsyyy actually opened an issue on that above. How about we merge this (mostly cleanup actually) and track work on the generic options in https://github.com/NixOS/nixpkgs/issues/257638?
