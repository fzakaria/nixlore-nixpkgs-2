From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openCVE
Date: Sat, 27 Apr 2024 23:10:01 +0000
Message-ID: <245688.c2081230708@nixpkgs.nixlore.dev>
In-Reply-To: <245688@nixpkgs.nixlore.dev>
References: <245688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245688#issuecomment-2081230708
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requires (missing):
-  [CPE](https://pypi.org/project/cpe/) 
- flask-debugtoolbar
- flask-user
- psycopg2-binary

After removing them from `package.nix`:
```
Checking runtime dependencies for opencve-1.5.0-py3-none-any.whl
  - flask==1.0.2 not satisfied by version 3.0.2
  - flask-admin==1.5.5 not satisfied by version 1.6.1
  - flask-assets==0.12 not satisfied by version 2.1.0
  - flask-debugtoolbar not installed
  - flask-sqlalchemy==2.3.2 not satisfied by version 3.1.1
  - flask-migrate==3.0.1 not satisfied by version 4.0.7
  - flask-login==0.4.1 not satisfied by version 0.6.3
  - flask-wtf==0.14.3 not satisfied by version 1.2.1
  - flask-user not installed
  - flask-paginate==0.5.2 not satisfied by version 2024.4.12
  - flask-restful==0.3.8 not satisfied by version 0.3.10
  - flask-limiter==1.4 not satisfied by version 3.5.1
  - sqlalchemy==1.3.1 not satisfied by version 2.0.29
  - sqlalchemy-utils==0.33.11 not satisfied by version 0.41.1
  - psycopg2-binary not installed
  - redis==3.3.11 not satisfied by version 5.0.1
  - arrow==0.13.1 not satisfied by version 1.3.0
  - celery==4.3.0 not satisfied by version 5.3.6
  - cpe not installed
  - untangle==1.1.1 not satisfied by version 1.2.1
  - requests==2.23.0 not satisfied by version 2.31.0
  - nested-lookup==0.2.18 not satisfied by version 0.2.25
  - deepdiff==4.0.7 not satisfied by version 6.7.1
  - gunicorn==20.0.4 not satisfied by version 21.2.0
  - vine==1.3.0 not satisfied by version 5.1.0
  - click==7.1.2 not satisfied by version 8.1.7
  - werkzeug==1.0.1 not satisfied by version 3.0.1
  - itsdangerous==1.1.0 not satisfied by version 2.1.2
  - markupsafe==1.1.1 not satisfied by version 2.1.5
  - jinja2==2.11.3 not satisfied by version 3.1.3
  - importlib-metadata==4.13.0 not satisfied by version 7.0.2
  - email-validator==1.1.0 not satisfied by version 2.1.1
```

i was using auto-generated package.nix by `nix-init`
