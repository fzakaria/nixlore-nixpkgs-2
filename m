From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 14:09:31 +0000
Message-ID: <117614.c808249772@nixpkgs.nixlore.dev>
In-Reply-To: <117614@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#issuecomment-808249772
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested b3fd176 w/ python38Packages.ldap, python39Packages.ldap, python27Packages.ldap, and pypy3Packages.ldap. 

Unfortunately the pypy test appears to be stochastically failing, but I'm not sure if we should investigate further (since they're not recurseIntoAttrs, I don't think pypy3Packages.{XYZ} are getting a lot of testing).

pypy log: https://gist.github.com/rmcgibbo/4633f28f44a31387790bc0cab9113b8a
