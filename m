From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.jsonschema: depend on pkgutil-resolve-name
Date: Thu, 15 Jun 2023 09:27:49 +0000
Message-ID: <237729.c1592695898@nixpkgs.nixlore.dev>
In-Reply-To: <237729@nixpkgs.nixlore.dev>
References: <237729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237729#issuecomment-1592695898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not following the upstream compiler end of life cycle but our own to reduce the major maintenance overhead of maintaining multiple versions of packages to support the entire range of python versions. We stopped maintaing python38Packages in #152307 1.5 years ago.
