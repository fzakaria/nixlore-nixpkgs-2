From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Fri, 29 Jan 2021 10:25:24 +0000
Message-ID: <106550.c769718923@nixpkgs.nixlore.dev>
In-Reply-To: <106550@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#issuecomment-769718923
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
> You have the following options to fix this:
> 
>     * Tell pytest(CheckHook) where to find the tests included in the package
> 
>     * Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
> 
>     * If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Fixed
