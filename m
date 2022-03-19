From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Sat, 19 Mar 2022 20:06:33 +0000
Message-ID: <164621.c1073073586@nixpkgs.nixlore.dev>
In-Reply-To: <164621@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#issuecomment-1073073586
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, ~airwave~ the vst-sdk is nonfree and the required source zip is no longer available last I checked.
But I think it uses stable so if you don't bump mono nothing should change?

Well I guess the vkd3d change might trigger a rebuild for stable (didn't check the dependencies myself), but I think we can assume that wouldn't actually affect an audio application anyway.
