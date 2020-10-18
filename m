From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.1
Date: Sun, 18 Oct 2020 00:35:08 +0000
Message-ID: <100827.r511024125@nixpkgs.nixlore.dev>
In-Reply-To: <100827@nixpkgs.nixlore.dev>
References: <100827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100827#pullrequestreview-511024125
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks or-tools 7.7, so we should upgrade or-tools to 8.0 at the same time.

Cc maintainers of other packages that would break:
* @andir @flokli (google-cloud-cpp)
* @petabyteboy @Infinisil (murmur)
* @ehmry @offlinehacker @RaghavSood (rippled)
