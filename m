From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvnamer: move out of python3Packages and fix requests-cache dependency
Date: Thu, 01 Jul 2021 05:52:13 +0000
Message-ID: <128848.r696840021@nixpkgs.nixlore.dev>
In-Reply-To: <128848@nixpkgs.nixlore.dev>
References: <128848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128848#pullrequestreview-696840021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Python packages are not allowed to override their Python dependencies.
Tvnamer seems to be an application though. It should be moved out of `pythonPackages`, use `buildPythonApplication, and override requests-cache using `packageOverrides`.
