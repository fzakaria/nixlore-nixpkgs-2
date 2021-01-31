From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable doesn't build on raspberry pi
Date: Sun, 31 Jan 2021 10:04:42 +0000
Message-ID: <110842.c770357319@nixpkgs.nixlore.dev>
In-Reply-To: <110842@nixpkgs.nixlore.dev>
References: <110842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110842#issuecomment-770357319
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to failure of the `modules-shunk` closure? The build Raspberry PI4 sd-image is broken for the last 3 weeks according to Hydra (see here https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_raspberrypi4.aarch64-linux/).
Maybe @samueldr can help?
