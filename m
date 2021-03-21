From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add support for JACK audio
Date: Sun, 21 Mar 2021 23:19:19 +0000
Message-ID: <114704.c803678277@nixpkgs.nixlore.dev>
In-Reply-To: <114704@nixpkgs.nixlore.dev>
References: <114704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114704#issuecomment-803678277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds happily for me, looks sensible to me, just wonder how people will feel about the ever increasing closure size of the default-built qemu.

People concerned with this could use qemuMinimal or we move features which you rarely need to off by default or qemuFull.
