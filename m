From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gegl_0_4 fails to build on darwin blocking the gimp test in nixpkgs-20.09-darwin
Date: Tue, 29 Sep 2020 19:07:13 +0000
Message-ID: <99108.c700921965@nixpkgs.nixlore.dev>
In-Reply-To: <99108@nixpkgs.nixlore.dev>
References: <99108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99108#issuecomment-700921965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gimp` on Hydra trunk shows _Last successful build 2020-06-10 08:16:17_, so I think we could "safely" drop it from channel-blocking packages for nixpkgs-20.09-darwin (and even newer).

EDIT: still, if applying the linked patch fixes it by itself...
