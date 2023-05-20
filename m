From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: escape runScript path
Date: Sat, 20 May 2023 23:38:23 +0000
Message-ID: <230693.c1556043023@nixpkgs.nixlore.dev>
In-Reply-To: <230693@nixpkgs.nixlore.dev>
References: <230693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230693#issuecomment-1556043023
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the `lens` package:
```
/nix/store/sayzkznm9n8knqmg5kdp1bwzxck8nfxb-lens-6.4.15-init: line 19: /home/elxreno/appimage-exec.sh -w /nix/store/53g61qbaqqskcwq4hbclgdrv4ik0p89m-lens-6.4.15-extracted --: No such file or directory
```
I've got this PR by bisecting the good and bad commits.
