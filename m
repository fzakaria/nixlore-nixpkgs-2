From: "kiyayo" <kiyayo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird is unable to subscribe to new rss feeds and update existing ones
Date: Mon, 18 Jul 2022 16:32:51 +0000
Message-ID: <181970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181970
X-GitHub-Login: kiyayo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to subscribe to a rss feed produces a feeds.json-$number.corrupt folder and updating existing feeds does nothing.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to rss feed subscription account and right click 
2. Click subscribe in the option menu
3. Enter url in the feed url textbox of the feed subscription dialog 
4. Click Add button
5. Repeat steps 1 and 2 but this time click Get Messages in the options menu

### Expected behavior
It should add a new folder for the rss feed I just subscribed to and it should add all the new posts for my existing subscriptions.



### Notify maintainers
@eelco
@lovesegfault 
@pierron
@vcunat 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.11 (Raccoon), 22.11pre392433.8f485713f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181970
