From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio cannot launch the Android emulator
Date: Sun, 14 Jan 2024 07:50:13 +0000
Message-ID: <167343.c1890875367@nixpkgs.nixlore.dev>
In-Reply-To: <167343@nixpkgs.nixlore.dev>
References: <167343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167343#issuecomment-1890875367
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.11, NixOS, 24.05 (Uakari), 24.05.20240113.7e6aa7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

works for me
![image](https://github.com/NixOS/nixpkgs/assets/12160/7c283d8d-ffc8-4548-9bd1-4fc69291d64d)

@Casul51 looking at logs it looks like your issue is unrelated to @mawis 

there are unfortunately too many variables, I can offer you to have a look at my configuration ( github:kirillrdy/dotfiles ), maybe it will help. Otherwise we can try to work on simple nixos config where android-studio emulator works
