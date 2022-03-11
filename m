From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial.withExtensions: deprecate phases
Date: Fri, 11 Mar 2022 15:38:34 +0000
Message-ID: <161543.c1065228213@nixpkgs.nixlore.dev>
In-Reply-To: <161543@nixpkgs.nixlore.dev>
References: <161543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161543#issuecomment-1065228213
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke mercurial.withExtensions (see the GitHub checks pane). Specifically, the patch and build steps need to be skipped, otherwise the hooks associated with them try to execute.
