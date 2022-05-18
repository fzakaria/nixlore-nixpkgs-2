From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ants: unbreak build with gcc stdenv
Date: Wed, 18 May 2022 13:30:12 +0000
Message-ID: <173305.c1130020872@nixpkgs.nixlore.dev>
In-Reply-To: <173305@nixpkgs.nixlore.dev>
References: <173305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173305#issuecomment-1130020872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect you want to override the gcc version on aarch64-linux, as the default is 9 so far, due to some other issues.
