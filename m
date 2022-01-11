From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Tue, 11 Jan 2022 09:19:15 +0000
Message-ID: <153825.c1009748833@nixpkgs.nixlore.dev>
In-Reply-To: <153825@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#issuecomment-1009748833
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae I did some deeper digging and got rid of `extraOpts` completely. I see that almost every option is available via the config file, except `--insecure` (useful for debug purpose, although discouraged) and `--diag-addr` - both implemented in the module. This should be more foolproof.
