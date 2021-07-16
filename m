From: "jcagui" <jcagui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_on_Ni?= =?utf-8?q?xOS_21.05?=
Date: Fri, 16 Jul 2021 07:42:18 +0000
Message-ID: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347
X-GitHub-Login: jcagui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since the last NixOS upgrade, from 20.09 to 21.05 version, I have this problem with audacity, the same as specified in this forum :

http://64.227.98.153/viewtopic.php?f=68&t=116712&sid=6be8c12ad6a39b289fb4d237fd9c0390

“Internal Error at DBConnection.cpp”

It occures after saving a project and quitting the audacity application.

and they say the solution migth be :
“SQLite must be compiled with SQLITE_ENABLE_DBPAGE_VTAB”

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@lheckemann

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1493.1f4e50f03c5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1493.1f4e50f03c5"`
 - channels(jc): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130347
