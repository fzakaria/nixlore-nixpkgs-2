From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [element-desktop] "Cannot reach homeserver"
Date: Thu, 21 Oct 2021 08:02:18 +0000
Message-ID: <142453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142453
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I start `element-desktop` and click on `Sign In` I get the error message saying

> There was a problem communicating with the homeserver, please try again later.

and

> Cannot reach homeserver
> Ensure you have a stable internet connection, or get in touch with the server admin

![Element-desktop-cannot reach homeserver](https://user-images.githubusercontent.com/38804798/138234648-a3bd3e59-4673-450a-94ca-a917ac622b73.png)

I've tested with both my VPN turned on and off, both before and after deleting the `$XDG_CONFIG_HOME/Element` directory.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `element-desktop`.
2. Start `element-desktop`
3. Click on `Sign In`

### Expected behavior

When I click on `Sign In` I should see something similar to this (taken from the website)

![Screenshot 2021-10-21 at 09-52-42 Element](https://user-images.githubusercontent.com/38804798/138235010-9480ae35-7b8a-4071-8113-bcd071a75db2.png)

### Additional context

No additional context what I know off.

### Notify maintainers

@yu-re-ka @Ma27 @sumnerevans @happysalada @Kloenk @petabyteboy 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12-100.fc33.x86_64, Fedora, 33 (KDE Plasma)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(ao): `"home-manager-21.05, nixpkgs-21.11pre323695.9aeeb7574fb, nixos-20.09-20.09.3827.389249fa9b3"`
 - nixpkgs: `/home/ao/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute: element-desktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142453
