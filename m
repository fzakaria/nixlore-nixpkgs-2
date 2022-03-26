From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppy: 1.1.0 -> 1.2.0
Date: Sat, 26 Mar 2022 15:35:04 +0000
Message-ID: <164469.c1079717423@nixpkgs.nixlore.dev>
In-Reply-To: <164469@nixpkgs.nixlore.dev>
References: <164469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164469#issuecomment-1079717423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit. Upstream uses setuptools-scm and the version number is not set. 

``result/lib/python3.10/site-packages/cppy-0.0.0.dist-info`` 

Going to fix that with the update later.
