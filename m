From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 02 Mar 2021 16:11:18 +0000
Message-ID: <91291.c789022207@nixpkgs.nixlore.dev>
In-Reply-To: <91291@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#issuecomment-789022207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:

```
  Using setuptoolsBuildPhase
  Using setuptoolsShellHook
  Sourcing pip-install-hook
  Using pipInstallPhase
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  qtPreHook
  Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
  builder for '/nix/store/cj3pjcndim4sp3b72f0i7jdqwdfy8ms8-python3.8-openlp-2.4.6.drv' failed with exit code
```
