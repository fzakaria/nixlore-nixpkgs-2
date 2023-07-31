From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Mon, 31 Jul 2023 22:37:23 +0000
Message-ID: <246448.c1659284891@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1659284891
X-GitHub-Login: jsirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer NixOS is pretty exotic in my world. Can you confirm that I can use a container to emulate this? I assume I can, but just to check. I'll be back at a keyboard August 3rd to repro, but I expect the workaround for now is to set PEX_ROOT somewhere writable. Pex does try to detect the default `~/.pex` is unwritable and fall back to tmp, but perhaps all these measures are foiled in this environment.
