From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix plugin loading order
Date: Fri, 26 Aug 2022 15:40:51 +0000
Message-ID: <188205.c1228651774@nixpkgs.nixlore.dev>
In-Reply-To: <188205@nixpkgs.nixlore.dev>
References: <188205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188205#issuecomment-1228651774
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't look into the details, but I confirm that with latest nixpkgs some plugins (in my case vimtex) didn't work. This PR fixes the issue.

I suspect that this PR will fix #187465 too
