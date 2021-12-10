From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero{,-gui}: 0.17.2.3 -> 0.17.3.0
Date: Fri, 10 Dec 2021 21:02:51 +0000
Message-ID: <150126.c991291148@nixpkgs.nixlore.dev>
In-Reply-To: <150126@nixpkgs.nixlore.dev>
References: <150126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150126#issuecomment-991291148
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, on another thought: Maybe it would be better just to backport 97a3b2af1dc0a781f6a5886b536628d374c65c4b into the release branch too to make further backports easier. After adding that commit, the ebf7c3606cb1e2225a6f833d196d056e60a0f76a from master should apply cleanly.

What do you think?
