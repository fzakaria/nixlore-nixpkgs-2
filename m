From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: whitelist addr-family `AF_UNIX`
Date: Fri, 03 Dec 2021 17:09:25 +0000
Message-ID: <148471.c985685855@nixpkgs.nixlore.dev>
In-Reply-To: <148471@nixpkgs.nixlore.dev>
References: <148471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148471#issuecomment-985685855
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks a bit weird because permitting `AF_INET` and `AF_INET6` is done by the module above. Not sure if we should maybe duplicate it for clarity's sake? Other than that, LGTM :+1:
