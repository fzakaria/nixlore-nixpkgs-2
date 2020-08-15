From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.portalocker: 1.7.0 -> 2.0.0
Date: Sat, 15 Aug 2020 20:37:07 +0000
Message-ID: <95531.c674444816@nixpkgs.nixlore.dev>
In-Reply-To: <95531@nixpkgs.nixlore.dev>
References: <95531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95531#issuecomment-674444816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, this creates a few regressions, probably hold off until azure packages bump accordingly

```
https://github.com/NixOS/nixpkgs/pull/95531
7 packages failed to build:
azure-cli python27Packages.applicationinsights python27Packages.msal-extensions python27Packages.portalocker python37Packages.azure-identity python37Packages.msal-extensions python38Packages.msal-extensions

4 packages built:
python37Packages.applicationinsights python37Packages.portalocker python38Packages.applicationinsights python38Packages.portalocker
```
