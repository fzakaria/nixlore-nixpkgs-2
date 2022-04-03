From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Sun, 03 Apr 2022 20:53:17 +0000
Message-ID: <166489.c1086947241@nixpkgs.nixlore.dev>
In-Reply-To: <166489@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#issuecomment-1086947241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flask-RESTful appears broken due to [flask-restful/flask-restful#936](https://github.com/flask-restful/flask-restful/issues/936). There's a fix, but not merged yet.

Adapted a change from flask-restx in [`ee355b0` (#166489)](https://github.com/NixOS/nixpkgs/pull/166489/commits/ee355b0e0ebfd40e352fdd1ab79700f7e2ecc3b8) regarding the JSON request problem.
