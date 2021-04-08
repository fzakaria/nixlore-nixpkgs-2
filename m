From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 22:03:12 +0000
Message-ID: <118854.r631863219@nixpkgs.nixlore.dev>
In-Reply-To: <118854@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#pullrequestreview-631863219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the frameworks which are not yet available with our SDK version should also be added with warnings/errors so that downstream consumers are not confused when something is missing.

This PR most likely misses the framework correction from https://github.com/NixOS/nixpkgs/pull/102306/files#diff-34860bb36a58093c5c4ab67a77c2f26ba61f00373a472e1c463560036f18120c and the compile corrections from https://github.com/NixOS/nixpkgs/pull/102306/files#diff-c4d8bbc3261c329aad6d37bf66765868a01dcf4b838d8622d16959d8597ebed8.
