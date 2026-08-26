From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdm: fails to create virtualenv
Date: Wed, 26 Aug 2026 23:34:04 +0000
Message-ID: <225730.c5432339121@nixpkgs.nixlore.dev>
In-Reply-To: <225730@nixpkgs.nixlore.dev>
References: <225730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225730#issuecomment-5432339121
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pdm-example-monorepo on  HEAD (a6b3f47) via 🐍 v3.14.7 via ❄️  impure (shell) 
❯ pdm install
WARNING: Lockfile is generated on an older version of PDM
WARNING: Lockfile hash doesn't match pyproject.toml, packages may be outdated
Updating the lock file...
DEPRECATED: `cross_platform` strategy is deprecated in favor of the new lock targets.
See docs: http://pdm-project.org/en/latest/usage/lock-targets/
WARNING: Project requires a python version of >=3.8, The virtualenv is being created for you as it cannot be matched to the right version.
INFO: python.use_venv is on, creating a virtualenv for this project...
Virtualenv is created successfully at /tmp/pdm-example-monorepo/.venv
Changes are written to pdm.lock.
  0:00:01 🔒 Lock successful.  
Synchronizing working set with resolved packages: 4 to add, 0 to update, 0 to remove

  ✔ Install pkg-core 0.1.0 successful
  ✔ Install pkg-first 0.1.0 successful
  ✔ Install pkg-second 0.1.0 successful
  ✔ Install click 8.1.3 successful

  0:00:01 🎉 All complete! 4/4
```

Looks to be working now.
