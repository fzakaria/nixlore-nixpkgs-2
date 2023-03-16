From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 09:28:31 +0000
Message-ID: <221290.c1471594362@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471594362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained on my last link, `isArm` was removed because it was the same as `isAarch32` (historically).

`isAarch`: I'm not sure why some attributes of `stdenv.hostPlatform` are missing from `stdenv`.
