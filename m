From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting segmentation fault on running lxappearance
Date: Wed, 19 Mar 2025 04:43:13 +0000
Message-ID: <163760.c2735315830@nixpkgs.nixlore.dev>
In-Reply-To: <163760@nixpkgs.nixlore.dev>
References: <163760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163760#issuecomment-2735315830
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some further digging, it appears that `lxappearance` does not support wayland. You can run it with xwayland if possible. Another alternative is to use `nwg-look` or similar program which is wayland native instead.
