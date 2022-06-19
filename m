From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: silence unused option warnings on 5.x kernels
Date: Sun, 19 Jun 2022 19:34:55 +0000
Message-ID: <164906.r1011560875@nixpkgs.nixlore.dev>
In-Reply-To: <164906@nixpkgs.nixlore.dev>
References: <164906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164906#pullrequestreview-1011560875
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

"linux: silence unused option warnings on 5.x kernels" reads to me as if you'd suppress those warnings.

But you do in fact fix their root cause by removing obsolete options and setting others conditionally based on kernel versions, so I'd be inclined to correctly say
"linux: remove obsolete options"
"linux: enable options based on supporting kernel version"

Ideally in two commits, or one if you'd like to combine the messages in a single still meaningful one.

Given afjs124's feedack, I'd highly appreciate you amending your commit(s).

Code-wise, this is clearly correct.
