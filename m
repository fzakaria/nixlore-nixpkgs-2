From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Thu, 31 Dec 2020 23:42:43 +0000
Message-ID: <96873.c753226254@nixpkgs.nixlore.dev>
In-Reply-To: <96873@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#issuecomment-753226254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 96873` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages failed to build and are new build failures:

- python37Packages.robomachine
- python37Packages.robotframework
- python37Packages.robotframework-databaselibrary
- python37Packages.robotframework-requests
- python37Packages.robotframework-selenium2library
- python37Packages.robotframework-seleniumlibrary
- python37Packages.robotframework-sshlibrary
- python37Packages.robotframework-tools
- python37Packages.robotstatuschecker
- python37Packages.robotsuite
- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-selenium2library
- python38Packages.robotframework-seleniumlibrary
- python38Packages.robotframework-sshlibrary
- python38Packages.robotframework-tools
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-selenium2library
- python39Packages.robotframework-seleniumlibrary
- python39Packages.robotframework-sshlibrary
- python39Packages.robotframework-tools
- python39Packages.robotstatuschecker
- python39Packages.robotsuite

I think it fails due to modeled failing which is fixed in #108084
