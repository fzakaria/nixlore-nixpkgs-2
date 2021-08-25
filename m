From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.16.0 -> 0.16.2
Date: Wed, 25 Aug 2021 16:53:29 +0000
Message-ID: <135361.c905707347@nixpkgs.nixlore.dev>
In-Reply-To: <135361@nixpkgs.nixlore.dev>
References: <135361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135361#issuecomment-905707347
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasoning for backporting: https://github.com/smallstep/certificates/commit/a864f0134db9acbf64d5155f7ab3a0dbea58dd5a could be considered a security-fix. As SHA256 is probably still safe this is not super important. I talked back to upstream and they will probably add a note to the release notes.
