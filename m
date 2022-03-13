From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Engineering apps
Date: Sun, 13 Mar 2022 16:37:52 +0000
Message-ID: <164019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164019
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

`nixpkgs` misses many apps for engineering. My focus is software engineering, and for now mainly apps for requirements engineering and I also prioritize project management ones. They will be in `pkgs/applications/science/engineering`. This issue is mainly for stating the purpose and to keep track of the effort. Maybe I should create I separate repository for that goal. But as in https://github.com/NixOS/nixpkgs/issues/164019#issuecomment-1068711670, I really want to have it in nixpkgs as to make it easier for users to find these software, making NixOS a very good platform (or the best) for learning and practicing software engineering.

Guide to the Software Engineering Body of Knowledge (SWEBOK) by IEEE Computer Society (IEEE CS):
- version 4, work in progress
  - https://waseda.app.box.com/v/ieee-cs-swebok
  - https://www.computer.org/volunteering/boards-and-committees/professional-educational-activities/software-engineering-committee/swebok-evolution
- version 3
  - http://swebokwiki.org/Main_Page
  - https://ieeecs-media.computer.org/media/education/swebok/swebok-v3.pdf

List of apps I'm trying and want to package below.

**HELP IS VERY WELCOME; I NEED YOUR HELP. PICK UP WHAT YOU ARE INTERESTED IN (BUILD FROM SOURCE, NO PRE-BUILT)**

# Requirements engineering

## Specification/Management

### CAIRIS

- homepage: <https://cairis.org>
- source: <https://github.com/cairis-platform/cairis>
- license: asl20
- platforms: unix, linux, darwin

### Ephemeris

- homepage:  <https://www.ephemeris.cloud/demo>
- source: <https://github.com/shuart/ephemeris>
- license: mit
- platforms: unix, linux, darwin

### DONE strictdoc <https://github.com/NixOS/nixpkgs/pull/163964>

- homepage: <https://strictdoc.readthedocs.io/en/stable>
- source: <https://github.com/strictdoc-project/strictdoc>
- license: asl20
- platforms: unix, linux, darwin

### rmToo <https://github.com/NixOS/nixpkgs/pull/163473>

- homepage: <http://rmtoo.florath.net>
- source: <https://github.com/florath/rmtoo>
- license: gpl3
- platforms: unix, linux, darwin

### REQUS

- homepage: <https://www.requs.org>
- source: <https://github.com/yegor256/requs>
- license: bsd3?
- platforms: unix, linux, darwin

### Clerq

- homepage: <https://nvoynov.github.io/clerq>
- source: <https://github.com/nvoynov/clerq>
- license: mit
- platforms: unix, linux, darwin

### DROPPED <s>OSRMT <https://github.com/NixOS/nixpkgs/pull/163400></s>

- homepage:
- source: <https://github.com/osrmt/osrmt>
- license: gpl2
- platforms: linux, darwin

### Redmine RE

- homepage:
- source: <https://github.com/tmerten/redmine_re>
- license: gpl2
- platforms: unix, linux, darwin

## Modeling: UML, BPMN, etc

### Modelio <https://github.com/NixOS/nixpkgs/pull/154188>

- homepage: <https://www.modelio.org>
- source: <https://github.com/ModelioOpenSource/Modelio>
- license: gpl3
- platforms: unix, linux, darwin

#### Build

- <https://github.com/ModelioOpenSource/Modelio/wiki/Build-Modelio-Index>
    -   <https://github.com/ModelioOpenSource/Modelio/wiki/Compile_modelio>
    -   <https://github.com/ModelioOpenSource/Modelio/wiki/Package_modelio>

### Eclipse Papyrus

- homepage: <https://www.eclipse.org/papyrus>
- source: <https://git.eclipse.org/r/papyrus/org.eclipse.papyrus>
- license: epl20
- platforms: unix, linux, darwin

#### Tags

- <https://stackoverflow.com/questions/2107484/what-is-the-difference-between-springs-ga-rc-and-m2-releases>
- <https://wiki.eclipse.org/Papyrus-RT/User/User_Guide/Papyrus-RT_RCP>

#### Build

- <https://wiki.eclipse.org/Papyrus/Papyrus_Developer_Guide>
- <https://wiki.eclipse.org/Papyrus/Papyrus_Developer_Guide/How_To-_Code_Contributing>
- <https://wiki.eclipse.org/Papyrus/Papyrus_Developer_Guide/Build_Process>

        git clone https://git.eclipse.org/r/papyrus/org.eclipse.papyrus

#### Contact

    <https://www.eclipse.org/forums/index.php?t=thread&frm_id=121>

#### Related
- <https://github.com/NixOS/nixpkgs/issues/162116>

### Eclipse Papyrus-RT

- homepage: <https://www.eclipse.org/papyrus-rt>
- source: <https://git.eclipse.org/r/papyrus-rt/org.eclipse.papyrus-rt>
- license: epl20
- platforms: unix, linux, darwin

requested in https://github.com/NixOS/nixpkgs/issues/164019#issuecomment-1118286636

#### Build
- https://wiki.eclipse.org/Papyrus-RT
- https://wiki.eclipse.org/Papyrus-RT/Developer
- https://wiki.eclipse.org/Papyrus-RT/Developer/Developer_Guide/Git_Repository

### Eclipse Capella

- homepage: <https://www.eclipse.org/capella>
- source: <https://github.com/eclipse/capella>
- license: epl20
- platforms: unix, linux, darwin

#### Build
- <https://github.com/eclipse/capella/wiki>
- <https://github.com/eclipse/capella/wiki/Dependency%20versions>
- <https://ci.eclipse.org/capella/>

        mvn clean verify -f releng/plugins/org.polarsys.capella.targets/pom.xml
        mvn clean install

###  DROPPED <s>Camunda Modeler</s> (not faithful enough to the standard)

- homepage: <https://camunda.com/products/modeler>
- source: <https://github.com/camunda/camunda-modeler>
- license: mit
- platforms: unix, linux, darwin

### UML Designer

- homepage: <https://www.umldesigner.org>
- source: <https://github.com/ObeoNetwork/UML-Designer>
- license: epl20
- platforms: unix, linux, darwin

### Bonita

- homepage: <https://www.bonitasoft.com>
- source: <https://github.com/bonitasoft/bonita-engine>, <https://github.com/bonitasoft-community/build-bonita>
- license: gpl21
- platforms: unix, linux, darwin

#### Build
- <https://github.com/bonitasoft/bonita-engine>
- <https://documentation.bonitasoft.com/building-community-edition-from-source>

#### Build
- https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
- https://github.com/svanderburg/node2nix
- https://github.com/svanderburg/node2nix#adding-additionalglobal-npm-packages-to-a-packaging-process=
- https://github.com/NixOS/nixpkgs/tree/master/pkgs/misc/base16-builder
- `node2nix --supplement-input supplements.json`
```json
[
  "node-gyp"
]
```
# Software design

## Entity-relationship diagram (ERD)

### DONE brModelo <https://github.com/NixOS/nixpkgs/pull/167729> <s>https://github.com/NixOS/nixpkgs/pull/161706</s>

- homepage: <https://www.sis4.com/brModelo>
- source: <https://github.com/chcandido/brModelo>
- license: gpl3
- platforms: unix, linux, darwin

## User interface, user experience (UI/UX)

### Penpot

- homepage: <https://penpot.app>
- source: <https://github.com/penpot/penpot>
- license: mpl2
- platforms: unix

### DONE Figma-Linux <https://github.com/NixOS/nixpkgs/pull/199546>

- homepage: <https://github.com/Figma-Linux/figma-linux>
- source: <https://github.com/Figma-Linux/figma-linux>
- license: gpl2
- platforms: linux

# Project management

### Zentao

- homepage: <http://www.zentao.pm>
- source: <https://github.com/easysoft/zentaopms>
- license: <https://github.com/easysoft/zentaopms/blob/master/COPYING>
- platforms: unix, linux, darwin

### OpenProject

- homepage: <https://www.openproject.org/>
- source: <https://github.com/opf/openproject>
- license: gpl3
- platforms: unix, linux, darwin

#### Build

- <https://github.com/opf/openproject/tree/dev/nix>

# Science/Research

## Parsifal <https://github.com/NixOS/nixpkgs/pull/196189>

Based on Kitchenham guidelines for systematic reviews in software engineering.

- homepage: <https://parsif.al>
- source: <https://github.com/vitorfs/parsifal>
- license: mit
- platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164019
