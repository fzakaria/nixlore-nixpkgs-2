From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.poetry-dynamic-versioning: 0.21.5 -> 1.0.1
Date: Tue, 29 Aug 2023 19:43:38 +0000
Message-ID: <252178.c1698030088@nixpkgs.nixlore.dev>
In-Reply-To: <252178@nixpkgs.nixlore.dev>
References: <252178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252178#issuecomment-1698030088
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252178` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- pentestgpt
- pentestgpt.dist
- python310Packages.langchain
- python310Packages.langchain.dist

  4 packages failed to build:

- python310Packages.heudiconv
- python310Packages.heudiconv.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist

  80 packages built:

- ansible-doctor
- ansible-doctor.dist
- ansible-later
- ansible-later.dist
- apkg
- apkg.dist
- copier
- copier.dist
- home-assistant-component-tests.litterrobot
- home-assistant-component-tests.minecraft_server
- home-assistant-component-tests.sia
- home-assistant-component-tests.yolink
- json-schema-for-humans (python310Packages.json-schema-for-humans)
- json-schema-for-humans.dist (python310Packages.json-schema-for-humans.dist)
- mcstatus (python310Packages.mcstatus)
- mcstatus.dist (python310Packages.mcstatus.dist)
- python310Packages.aiomqtt
- python310Packages.aiomqtt.dist
- python310Packages.dataclasses-json
- python310Packages.dataclasses-json.dist
- python310Packages.dunamai
- python310Packages.dunamai.dist
- python310Packages.formulaic
- python310Packages.formulaic.dist
- python310Packages.ibis-framework
- python310Packages.ibis-framework.dist
- python310Packages.interface-meta
- python310Packages.interface-meta.dist
- python310Packages.lifelines
- python310Packages.lifelines.dist
- python310Packages.nipype
- python310Packages.nipype.dist
- python310Packages.poetry-dynamic-versioning
- python310Packages.poetry-dynamic-versioning.dist
- python310Packages.pybids
- python310Packages.pybids.dist
- python310Packages.pylitterbot
- python310Packages.pylitterbot.dist
- python310Packages.pysiaalarm
- python310Packages.pysiaalarm.dist
- python310Packages.python-youtube
- python310Packages.python-youtube.dist
- python310Packages.spyse-python
- python310Packages.spyse-python.dist
- python310Packages.yolink-api
- python310Packages.yolink-api.dist
- python311Packages.aiomqtt
- python311Packages.aiomqtt.dist
- python311Packages.dataclasses-json
- python311Packages.dataclasses-json.dist
- python311Packages.dunamai
- python311Packages.dunamai.dist
- python311Packages.formulaic
- python311Packages.formulaic.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.interface-meta
- python311Packages.interface-meta.dist
- python311Packages.json-schema-for-humans
- python311Packages.json-schema-for-humans.dist
- python311Packages.lifelines
- python311Packages.lifelines.dist
- python311Packages.mcstatus
- python311Packages.mcstatus.dist
- python311Packages.nipype
- python311Packages.nipype.dist
- python311Packages.poetry-dynamic-versioning
- python311Packages.poetry-dynamic-versioning.dist
- python311Packages.pybids
- python311Packages.pybids.dist
- python311Packages.pylitterbot
- python311Packages.pylitterbot.dist
- python311Packages.pysiaalarm
- python311Packages.pysiaalarm.dist
- python311Packages.python-youtube
- python311Packages.python-youtube.dist
- python311Packages.spyse-python
- python311Packages.spyse-python.dist
- python311Packages.yolink-api
- python311Packages.yolink-api.dist

The heudiconv package fails before this PR too:
```
error: builder for '/nix/store/zgqhzj48fa5fm0waqki987hq02wxn3ic-python3.10-heudiconv-0.13.1.drv' failed with exit code 1;
...
       > ERROR Missing dependencies:
       >       versioningit~=1.0
```
