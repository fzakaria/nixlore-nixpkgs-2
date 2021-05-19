From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Wed, 19 May 2021 18:00:37 +0000
Message-ID: <123323.r663510304@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#pullrequestreview-663510304
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I missed something, these hooks like they will be ran unconditionally. Should we have some test to see if the package in question is a conda package?
