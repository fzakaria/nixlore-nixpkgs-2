From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.portalocker: 1.7.0 -> 2.2.1
Date: Wed, 24 Mar 2021 05:32:56 +0000
Message-ID: <117444.c805512566@nixpkgs.nixlore.dev>
In-Reply-To: <117444@nixpkgs.nixlore.dev>
References: <117444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117444#issuecomment-805512566
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes some regressions:
```
5 packages failed to build:
azure-cli python38Packages.azure-identity python38Packages.msal-extensions python39Packages.azure-identity python39Packages.msal-extensions

4 packages built:
python38Packages.applicationinsights python38Packages.portalocker python39Packages.applicationinsights python39Packages.portalocker
```
