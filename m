From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prometheus-flask-exporter: init at 0.18.1
Date: Mon, 08 Feb 2021 19:51:50 +0000
Message-ID: <111474.c775400726@nixpkgs.nixlore.dev>
In-Reply-To: <111474@nixpkgs.nixlore.dev>
References: <111474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111474#issuecomment-775400726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
> You have the following options to fix this:
>
> Tell pytest(CheckHook) where to find the tests included in the package
> Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to fetchFromGitHub.
If the Packages does not contain any tests add 'doCheck = false;' and a pythonImportsCheck.
