From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Thu, 06 Jul 2023 20:54:21 +0000
Message-ID: <241870.c1624297205@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1624297205
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying out this PR, @trofi. At first glance the failed tests might be related to [bug #61561: [grotty] remove 'sgr' device control command](https://savannah.gnu.org/bugs/?61561). Does this seem plausible to you?
If you have extra CPU cycles to spare retesting on a clean `staging` would help validate whether it is a man-db using groff 1.23.0 issue or something else.
