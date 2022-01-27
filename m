From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home group-readable
Date: Thu, 27 Jan 2022 18:15:00 +0000
Message-ID: <156845.c1023510331@nixpkgs.nixlore.dev>
In-Reply-To: <156845@nixpkgs.nixlore.dev>
References: <156845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156845#issuecomment-1023510331
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well do it all properly then! Pushed a commit making it use tmpfiles, because only removing `createHome` broke the tests.
