From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icon with thunderbird 91.x
Date: Sat, 20 Nov 2021 13:06:22 +0000
Message-ID: <146478.c974647708@nixpkgs.nixlore.dev>
In-Reply-To: <146478@nixpkgs.nixlore.dev>
References: <146478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146478#issuecomment-974647708
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed on my 21.05 system now, although I had to compile thunderbird from source ([#146719](https://github.com/NixOS/nixpkgs/issues/146719#issuecomment-974567569)).

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.05.4132.24528474d2b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(bt1cn): `"unstable-21.11pre325810.2deb07f3ac4"`
 - channels(root): `"nixos-21.05.4132.24528474d2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

![image](https://user-images.githubusercontent.com/23431373/142727458-63339777-8a8f-40dd-af94-28ef1592c7a5.png)
