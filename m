From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plexamp: no playback
Date: Wed, 03 Mar 2021 08:52:05 +0000
Message-ID: <114963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114963
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Plexamp opens fine, can connect to my library fine, but when I try to play anything the playback screen pops up for a second and then goes away again. The following message is printed to console:

```
ALSA lib pulse.c:242:(pulse_connect) PulseAudio: Unable to connect: Connection refused
```

Also reported upstream [here](https://forums.plex.tv/t/plexamp-on-linux-no-playback/695711).

**To Reproduce**
Steps to reproduce the behavior:
1. Open plexamp
2. (login if you haven't, but you need a paid plex pass for this)
3. Try to play anything

**Expected behavior**
Music playing

**Notify maintainers**
@killercup 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(synthetica): `"nixos-19.09pre179307.bc94dcf5002"`
 - nixpkgs: `/nix/store/asgzxf2rs3jv6qpm8fxvssh0zs02ac4k-nixos-unstable-2021-02-24-f6b5bfd`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [plexamp]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114963
