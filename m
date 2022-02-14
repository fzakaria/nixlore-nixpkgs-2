From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Mon, 14 Feb 2022 17:53:21 +0000
Message-ID: <152160.c1039379902@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#issuecomment-1039379902
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.2.2. Needed to pin uvicorn to stay compatible with asgiref. Fixed django-auth-ldap (#160012) which got broken in the latest python-updates cycle.

And still gunicorn is crashing in the NixOS test. Would love for more eyes on this.
