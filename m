From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roundcube: Unsupported PHP version
Date: Sat, 05 Jun 2021 09:56:28 +0000
Message-ID: <125778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125778
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Roundcube just responds with the following message:
```
Unsupported PHP version. Required PHP >= 5.4 and < 8.0.
```
Same thing in the systemd logs:
```
Jun 05 11:42:25 malvohost systemd[1]: Finished roundcube-setup.service.
Jun 05 11:42:25 malvohost systemd[1]: roundcube-setup.service: Succeeded.
Jun 05 11:42:25 malvohost roundcube-setup-start[39546]: Unsupported PHP version. Required PHP >= 5.4 and < 8.0.
Jun 05 11:42:25 malvohost roundcube-setup-start[39542]:  2019092900
Jun 05 11:42:25 malvohost systemd[1]: Starting roundcube-setup.service...
```
**Notify maintainers**

@Vskilet

**Metadata**
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.11.20210605.b820b31 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos, home-manager"`
 - channels(malte): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- roundcube
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125778
