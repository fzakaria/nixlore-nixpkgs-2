From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: fix aarch64 builds and make raspi deps optional
Date: Sat, 05 Dec 2020 16:34:01 +0000
Message-ID: <105487.c739318052@nixpkgs.nixlore.dev>
In-Reply-To: <105487@nixpkgs.nixlore.dev>
References: <105487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105487#issuecomment-739318052
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 should this get more approvals

@kisik21 I don't think it's necessary, given that the chance that it fixes more than it breaks is very high. I just pinged @samueldr because I know that my change broke Mobile NixOS, and I don't have a NixOS aarch64 device to test it myself.

But I agree we shouldn't wait too long, thus merging.
