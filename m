From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Tue, 03 May 2022 07:30:12 +0000
Message-ID: <171354.c1115813090@nixpkgs.nixlore.dev>
In-Reply-To: <171354@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#issuecomment-1115813090
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you elaborate a bit on why you had to add a new check dependency to flask-security-too?
> 
> It was removed from passlib's `propagatedBuildInputs`. I'm just following what upstream flask-security-too does: https://github.com/Flask-Middleware/flask-security/blob/a3af228a2067db770152289c6d98a564553ff107/requirements/tests.txt#L9

Thanks, that seems sensible.
But why do you include this change in the PR to update trytond? AFAIK it doesn't even depend on Flask-Security-Too. Did the build fail otherwise?
