From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add commandLineArgs
Date: Sat, 03 Sep 2022 17:07:14 +0000
Message-ID: <187764.c1236165500@nixpkgs.nixlore.dev>
In-Reply-To: <187764@nixpkgs.nixlore.dev>
References: <187764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187764#issuecomment-1236165500
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR is merged, the following overlay can be used to try it out:

```nix
final: prev:
with prev;
{
  vscode = callPackage "${
    builtins.fetchTarball "https://github.com/SamLukeYes/nixpkgs/archive/vscode.tar.gz"
  }/pkgs/applications/editors/vscode/vscode.nix" {};
}
```
