From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTTPie ignores system certificates
Date: Tue, 04 Aug 2020 14:58:29 +0000
Message-ID: <94666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94666
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

HTTPie does not know about certificates in `/etc/ssl/certs/ca-certificates.crt`.

**To Reproduce**
Steps to reproduce the behavior:
1. Add a new CA to the system certificates
2. Run `http get <resource>` where `resource` needs the new CA
3. Run `curl <resource>` to see that the system certificate actually works

**Expected behavior**

HTTPie should know about certificates in  `/etc/ssl/certs/ca-certificates.crt`.

**Notify maintainers**

@schneefux

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09.20200801.840c782 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"nixos-20.09pre236721.840c782d507, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
See also: https://github.com/jakubroztocil/httpie/issues/480

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94666
