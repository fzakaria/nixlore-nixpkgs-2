From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix missing libGLESv2.so.2
Date: Wed, 23 Jun 2021 14:46:17 +0000
Message-ID: <127914.c866902282@nixpkgs.nixlore.dev>
In-Reply-To: <127914@nixpkgs.nixlore.dev>
References: <127914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127914#issuecomment-866902282
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, linking the lib doesn't actually help. I've managed to fix this only adding `libGL` into the derivation. Now 100% of runs window is always displayed 🤔
