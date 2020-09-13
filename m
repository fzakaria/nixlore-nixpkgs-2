From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: Support environmentFile
Date: Sun, 13 Sep 2020 23:37:34 +0000
Message-ID: <97933.c691742210@nixpkgs.nixlore.dev>
In-Reply-To: <97933@nixpkgs.nixlore.dev>
References: <97933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97933#issuecomment-691742210
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are going to store secrets in /tmp I think `PrivateTmp` might be beneficial.
