From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KHelpCenter doesn't display correctly
Date: Tue, 09 Nov 2021 21:45:49 +0000
Message-ID: <145255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145255
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In KHelpCenter (a software allowing to access documentations), Image at the top of the page aren't displayed, and the styling doesn't seems to be correct.

![image](https://user-images.githubusercontent.com/22586596/141008928-d069a9a5-e1e5-4103-b09c-05de6dbfe66f.png)
(screenshot taken with XDG_DATA_DIRS empty)

(here is a link with a screenshot of what it should correctly display https://apps.kde.org/help/ )

The styling seems to apply correctly to info page thought (but not the top image ) :
![image](https://user-images.githubusercontent.com/22586596/141009324-0496ebf3-2537-4025-874c-c71c47da5299.png)

(here with the default XDG_DATA_DIRS)

### Steps To Reproduce
Steps to reproduce the behavior:
1. install kmymoney (packages kmymoney)
2. run kmoney
3. Go the introduction pages under fondamental
4. Observe that there is a broken image icon and a strange (probably no) styling

### Expected behavior
The documentation content looks similar to what is on the screenshot on the website (no difference outside of screen size/icon theme/color theme).

### Screenshots
(put them in the bug description)

### Additional context
tested on the current master ( 4ffeb7bdde1b10412870bcdb6e20714f197364bf ))

### Notify maintainers
No maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.14, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `""`
 - channels(marius): `"home-manager, mariusnur, mlpnur, nixos-21.11pre326640.e544ee88fa4, nixpkgs-21.11pre326640.e544ee88fa4, nur, ricenur"`
 - nixpkgs: `/home/marius/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kmymoney
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145255
