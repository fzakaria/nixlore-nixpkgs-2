From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-httpauth: 4.2.0 -> 4.3.0
Date: Sun, 02 May 2021 13:15:46 +0000
Message-ID: <121482.r649915402@nixpkgs.nixlore.dev>
In-Reply-To: <121482@nixpkgs.nixlore.dev>
References: <121482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121482#pullrequestreview-649915402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.

We should use `${python.interpreter} -m unittest discover` instead.
