From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Wed, 20 Jan 2021 01:36:26 +0000
Message-ID: <107440.c763263883@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-763263883
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ankhers no worries, really greatful for your help here!
I left it with all 0 so that people could confirm that nix would complain and tell them the right mixSha256 to put. I realize now it's not clear. If you prefer, I can update to the real mixSha256. Let me know what works best for you.
(the longer reason I did this, is that if you put null, nix doesn't say anything. So you might think it would work while it doesn't)
