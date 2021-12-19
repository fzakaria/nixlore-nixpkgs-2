From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.marshmallow-sqlalchemy: 0.26.1 -> 0.27.0
Date: Sun, 19 Dec 2021 17:14:55 +0000
Message-ID: <151272.c997427963@nixpkgs.nixlore.dev>
In-Reply-To: <151272@nixpkgs.nixlore.dev>
References: <151272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151272#issuecomment-997427963
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64
```
builder for '/nix/store/jk1lbvxjvq6s83plgy71l2haf6cp9bpp-python3.8-flask-appbuilder-3.4.1.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: python-dateutil<3,>=2.3 in /nix/store/krrnq9yv90m1iw96d34vnk4id0w876zw-python3.8-python-dateutil-2.8.2/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (2.8.2)
  Requirement already satisfied: SQLAlchemy in /nix/store/lqgq3v0p42lrm2ksc4rh8827snp1406n-python3.8-SQLAlchemy-1.4.27/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (1.4.27)
  Requirement already satisfied: email-validator<2,>=1.0.5 in /nix/store/q7a0v6vzygqi5pdhk305gbsgvkm99mdb-python3.8-email-validator-1.1.3/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (1.1.3)
  Requirement already satisfied: prison in /nix/store/6w6pwcb5lfvpbfysi5dhas3fwbl9bkhl-python3.8-prison-0.1.3/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (0.1.3)
  Requirement already satisfied: Flask-JWT-Extended>=4.1.0 in /nix/store/p52nxcm715wi7lgxg1gy9l4jz2krwam2-python3.8-Flask-JWT-Extended-4.3.1/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (4.3.1)
  Requirement already satisfied: Flask-WTF in /nix/store/caz6rllgqh2qpi57vg72km1whzj24jhd-python3.8-Flask-WTF-1.0.0/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (1.0.0)
  Requirement already satisfied: click<9,>=6.7 in /nix/store/f1blw35mdc70f2lrhlyl87nm87f7271w-python3.8-click-8.0.3/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (8.0.3)
  Requirement already satisfied: sqlalchemy-utils<1,>=0.32.21 in /nix/store/dq1d5vciqjb02xvapzhv0c1k9cplk36i-python3.8-sqlalchemy-utils-0.37.7/lib/python3.8/site-packages (from Flask-AppBuilder==3.4.1) (0.37.7)
  ERROR: Could not find a version that satisfies the requirement marshmallow-sqlalchemy<0.27.0,>=0.22.0 (from flask-appbuilder) (from versions: none)
  ERROR: No matching distribution found for marshmallow-sqlalchemy<0.27.0,>=0.22.0
```
