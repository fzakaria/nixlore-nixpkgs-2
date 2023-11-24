From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/localtime: fix
Date: Fri, 24 Nov 2023 11:30:59 +0000
Message-ID: <186369.c1825540276@nixpkgs.nixlore.dev>
In-Reply-To: <186369@nixpkgs.nixlore.dev>
References: <186369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186369#issuecomment-1825540276
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this requires geoclue to be enabled separately due to https://github.com/NixOS/nixpkgs/pull/175831/files#diff-de3c1d61287af99923cfd923ab31da24f20636f2c3f1c41ec42f16fac39b5bf1L24-R25

Should `services.geoclue.enable = true;` be included here?
