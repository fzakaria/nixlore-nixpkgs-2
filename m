From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Thu, 06 Aug 2020 07:03:38 +0000
Message-ID: <94444.c669746550@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-669746550
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current mesa in auto mode prints
> Gallium drivers: r300 r600 radeonsi nouveau virgl svga swrast iris

so in your place I'd remove the `hardware.opengl.package` definition to avoid possible interaction with override in the commit that you're testing.
