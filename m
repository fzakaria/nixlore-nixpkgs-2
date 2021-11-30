From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/github-runner: `!` for `ExecStartPre=`, always clean up token
Date: Tue, 30 Nov 2021 20:03:06 +0000
Message-ID: <148047.c982975630@nixpkgs.nixlore.dev>
In-Reply-To: <148047@nixpkgs.nixlore.dev>
References: <148047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148047#issuecomment-982975630
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine failed to start with permission errors, I'm not that familiar with systemd, I hope you have an idea, otherwise I can go digging.

```
systemd[1]: Starting GitHub Actions runner...
2j6pinxkrxvnsd4w64y7wh18chydyqr1-github-runner-own-config-tokens.sh[74635]: install: cannot create regular file '/run/github-runner/runnername/.new-token': Permission denied
systemd[1]: github-runner.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: github-runner.service: Failed with result 'exit-code'.
systemd[1]: Failed to start GitHub Actions runner.
warning: error(s) occurred while switching to the new configuration
```

```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-unstable-small-22.05pre334838.7b031d0d99e, nixos-unstable-22.05pre334685.8a308775674, nixos-22.05pre334685.8a308775674"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
