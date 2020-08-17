From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Not_access_local_directory_(such_as_'/home/user/...')_in_the_ru?= =?utf-8?q?nHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C=E2=80=9Cins?= =?utf-8?q?tallPhase=E2=80=9D_..._=3F?=
Date: Mon, 17 Aug 2020 06:56:16 +0000
Message-ID: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I change the file /home/prehonor/Public/Code/nixpkgs/pkgs/applications/editors/jetbrains/common.nix as below:
  makeWrapper "${yourProgrameLoc}/bin/${loName}.sh" "$out/bin/${execName}" \
  ...
Then ,I got the error
"Builder called die: Cannot wrap '/ah/prehonor/Programmers/WebStorm/bin/webstorm.sh' because it is not an executable file"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95656
