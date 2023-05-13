From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_s2geometry:_0.9.0_=E2=86=92_0.11.1,_enable_on_d?= =?utf-8?q?arwin?=
Date: Sat, 13 May 2023 22:15:56 +0000
Message-ID: <203123.r1425467205@nixpkgs.nixlore.dev>
In-Reply-To: <203123@nixpkgs.nixlore.dev>
References: <203123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203123#pullrequestreview-1425467205
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~Can't comment on darwin, but if it builds on darwin that's a step forward.
Otherwise, I think you just need to bump the abesil-cpp version and then this will be good to go!~
I was mistaken. There's still the issue with pure-maps not finding the abseil-cpp headers when inlcuding s2geometry's headers.
