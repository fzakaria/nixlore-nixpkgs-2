From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 12:43:08 +0000
Message-ID: <239389.c1625361054@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625361054
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently some configurations make getty@tty1 running from start. Because it doesn't work for me without such a change. Moreover, sddm even with the current nixos-unstable starts not at every launch for me, maybe due to the same reason, but restarting it helps.
