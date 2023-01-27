From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2022-12-29
Date: Fri, 27 Jan 2023 03:36:33 +0000
Message-ID: <208232.c1405976304@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232#issuecomment-1405976304
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this PR broke mailman-web according to [Hydra](https://hydra.nixos.org/build/205412309):

```
Could not find a version that satisfies the requirement SQLAlchemy>=1.4.18 (from flask-sqlalchemy) (from versions: none)
```

But haven't done proper bisect so not yet sure.
