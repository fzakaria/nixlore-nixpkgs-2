From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run pytest tests in parallel for dm-haiku, optax, tensorflow-datasets, flax
Date: Wed, 30 Mar 2022 03:12:58 +0000
Message-ID: <166163.c1082576107@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163#issuecomment-1082576107
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, really. This is often done wrong or forgotten.

This sounds like a good idea. A quick search turned up 41 files that contain "pytest-xdist" but not "pytestFlagsArray":
* pkgs/development/python-modules/extractcode/default.nix
* pkgs/development/python-modules/scipy/default.nix
* pkgs/development/python-modules/ansible-runner/default.nix
* pkgs/development/python-modules/typer/default.nix
* pkgs/applications/audio/quodlibet/default.nix
* pkgs/development/python-modules/pytest-django/default.nix
* pkgs/development/tools/misc/gef/default.nix
* pkgs/top-level/python2-packages.nix
* pkgs/development/python-modules/django-oauth-toolkit/default.nix
* pkgs/development/python-modules/pip-tools/default.nix
* pkgs/development/python-modules/nipype/default.nix
* pkgs/development/python-modules/ocrmypdf/default.nix
* pkgs/development/python-modules/mitmproxy/default.nix
* pkgs/top-level/python-packages.nix
* pkgs/development/python-modules/commoncode/default.nix
* pkgs/development/python-modules/lazy_import/default.nix
* pkgs/development/python-modules/apache-beam/default.nix
* pkgs/development/python-modules/wandb/default.nix
* pkgs/development/python2-modules/hypothesis/default.nix
* pkgs/development/python-modules/aria2p/default.nix
* pkgs/development/python-modules/requests/default.nix
* pkgs/tools/admin/awscli2/default.nix
* pkgs/development/python2-modules/pytest-xdist/default.nix
* pkgs/applications/science/misc/cwltool/default.nix
* pkgs/applications/graphics/dosage/default.nix
* pkgs/development/compilers/vyper/default.nix
* pkgs/development/tools/analysis/checkov/default.nix
* pkgs/development/python-modules/pyppeteer/default.nix
* pkgs/development/python-modules/typecode/default.nix
* pkgs/development/python-modules/dyn/default.nix
* pkgs/top-level/python-aliases.nix
* pkgs/development/python-modules/pikepdf/default.nix
* pkgs/tools/security/cve-bin-tool/default.nix
* pkgs/development/python-modules/pytest-order/default.nix
* pkgs/development/python-modules/keras/default.nix
* pkgs/development/python-modules/psautohint/default.nix
* pkgs/development/python-modules/pytest-json-report/default.nix
* pkgs/development/python-modules/plugincode/default.nix
* pkgs/tools/admin/lexicon/default.nix
* pkgs/development/python-modules/pytest-xdist/default.nix
* pkgs/development/python-modules/librouteros/default.nix
