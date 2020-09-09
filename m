From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waybar fonts broken by #97146
Date: Wed, 09 Sep 2020 18:59:12 +0000
Message-ID: <97585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97585
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Update to c1c85b9bade
2. Run `waybar`

**Expected behavior**
A clear and concise description of what you expected to happen.
Configured fonts working the same as before

**Screenshots**
If applicable, add screenshots to help explain your problem.
Before #97146
![2020-09-09-20:50:57-screenshot](https://user-images.githubusercontent.com/12877905/92641044-781c3f00-f2de-11ea-8a77-d28abeec7281.png)

After #97146
![2020-09-09-20:52:51-screenshot](https://user-images.githubusercontent.com/12877905/92641085-82d6d400-f2de-11ea-8c07-c2298658d18e.png)

**Additional context**
Add any other context about the problem here.

`Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"`
is present in the log of waybar starting on c1c85b9bade

I am running `waybar` from unstable on `nixos-20.03`
I was unable to test on `nixos-20.09`, because the manual pages failed to build on that branch. Note, that I'm tracking branches from https://github.com/NixOS/nixpkgs-channels

`waybar` from latest master works fine on 20.03.

**Notify maintainers**

cc @FRidh as author of #97146

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.7-zen1, NixOS, 20.03.git.89e0acdf158 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/home/rvolosatovs/src/github.com/rvolosatovs/infrastructure/vendor/nixpkgs/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: waybar
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97585
