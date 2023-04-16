From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 07:04:43 +0000
Message-ID: <201027.c1510131730@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510131730
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe package derivations are the wrong approach. What if instead we just had a map of package names to attribute sets of additions to the `buildFlutterApplication` call?

This is similar to how Home Assistant on NixOS works - it has a map of component names to dependencies to add.
