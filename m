From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sat, 31 Oct 2020 18:53:17 +0000
Message-ID: <102235.c719973294@nixpkgs.nixlore.dev>
In-Reply-To: <102235@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#issuecomment-719973294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandbox issue I guess:

```
patching script interpreter paths in ../tools
../tools/plugin-grapher/setup.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
../tools/merge_authors_json.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
../tools/labelgenerator/setup.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
../tools/l10n_extract.sh: interpreter directive changed from "/bin/bash" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash"
../tools/l10n_compile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash"
../tools/get_git_authors.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
../tools/docgenerator/setup.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
/build/source/openpaperwork-gtk/../tools/l10n_compile.sh \
        "/build/source/openpaperwork-gtk/l10n" \
        "/build/source/openpaperwork-gtk/src/openpaperwork_gtk/l10n" \
        "openpaperwork_gtk"
make: /bin/sh: No such file or directory
make: *** [Makefile:84: l10n_compile] Error 127
builder for '/nix/store/s5dbr9031m758q67sb23y1vv4hwbadh2-python3.8-openpaperwork-gtk-2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/xan94k2r532amf22kapbyy01fhqvdmdc-python3.8-paperwork-backend-2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xan94k2r532amf22kapbyy01fhqvdmdc-python3.8-paperwork-backend-2.0.drv' failed
```
