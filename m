From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.15 -> 3.17.1
Date: Fri, 05 Aug 2022 05:50:15 +0000
Message-ID: <185177.c1206069511@nixpkgs.nixlore.dev>
In-Reply-To: <185177@nixpkgs.nixlore.dev>
References: <185177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185177#issuecomment-1206069511
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed prefixing PATH since iptables can be passed with the CR_IPTABLES environment variable: https://github.com/checkpoint-restore/criu/blob/7d7d25f946e10b00c522dc44eb9c60d9eba2e7a0/criu/net.c#L1974
