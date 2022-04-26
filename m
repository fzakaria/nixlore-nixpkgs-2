From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: Cannot connect github account
Date: Tue, 26 Apr 2022 13:32:36 +0000
Message-ID: <170419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170419
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to connect a github account will open a browser, request access, and finally fail to send the access token to the application as it can't be opened.

### Steps To Reproduce
Steps to reproduce the behavior:
1. File > Settings
2. Sign in to Github 
![image](https://user-images.githubusercontent.com/91939214/165310594-10079bb1-d537-44c5-b0f5-6abd5f146ec2.png)

3. Login and give access

### Expected behavior

The github desktop app should be opened after the token has been given access

### Screenshots

![image](https://user-images.githubusercontent.com/91939214/165310752-b0ec78b7-5efa-4593-be80-afa5df17ea20.png)


### Additional context

It's trying to call `x-github-desktop-dev-auth://oauth?code=CODE&state=STATE`

### Notify maintainers

@dan4ik605743

### Metadata


```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337100.7b38b03d76a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170419
