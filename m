From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: write `systemd-repart` output to `$out/repart-output.json`
Date: Tue, 01 Aug 2023 19:36:22 +0000
Message-ID: <246603.c1660961110@nixpkgs.nixlore.dev>
In-Reply-To: <246603@nixpkgs.nixlore.dev>
References: <246603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246603#issuecomment-1660961110
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

> However, I'm a little sad to not be able to have the nice output in stdout AND write it to a file as a json.

Yeah, I was thinking the same. Unfortunately, running `systemd-dissect` on the result is as close as it gets.
