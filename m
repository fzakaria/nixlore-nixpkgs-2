From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.greenlet: 0.4.16 -> 0.4.17"
Date: Fri, 20 Nov 2020 00:53:04 +0000
Message-ID: <104327.c730731163@nixpkgs.nixlore.dev>
In-Reply-To: <104327@nixpkgs.nixlore.dev>
References: <104327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104327#issuecomment-730731163
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a decent "short term fix", but a long term fix will probably include bumping `gevent` and bumping `greenlet` on staging, as detailed here: https://github.com/python-greenlet/greenlet/issues/217#issuecomment-730708371
