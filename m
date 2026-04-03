From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Support custom fetch functions in mkYarnModules
Date: Fri, 03 Apr 2026 11:46:21 +0000
Message-ID: <140510.c4183144410@nixpkgs.nixlore.dev>
In-Reply-To: <140510@nixpkgs.nixlore.dev>
References: <140510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140510#issuecomment-4183144410
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't read all the details of this issue, but `mkYarnPackage` is being removed in:

- https://github.com/NixOS/nixpkgs/pull/493108

Please report any issues with `yarn{Config,Build}Hook` and `fetchYarnDeps` in a new issue.
