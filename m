From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: switch to pytestCheckHook
Date: Sat, 18 Dec 2021 04:04:32 +0000
Message-ID: <124528.c997139029@nixpkgs.nixlore.dev>
In-Reply-To: <124528@nixpkgs.nixlore.dev>
References: <124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124528#issuecomment-997139029
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`disabled = pythonOlder "3.6";` breaks `pkgs.mysql-workbench`, related PR: https://github.com/NixOS/nixpkgs/issues/148779
`pkgs.mysql-workbench` -> `python2Packages.paramiko` -> `python2.pynacl`.
