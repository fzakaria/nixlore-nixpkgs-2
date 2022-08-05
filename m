From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Fri, 05 Aug 2022 22:52:53 +0000
Message-ID: <185090.r1064218658@nixpkgs.nixlore.dev>
In-Reply-To: <185090@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#pullrequestreview-1064218658
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Needs to set up the `checkPhase` using `${python.interpreter} -m unittest discover` 
- Needs to set up `pythonImportsCheck` for `flask_basicauth`
