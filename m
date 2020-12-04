From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox removed all my add-ons
Date: Fri, 04 Dec 2020 13:59:14 +0000
Message-ID: <105885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105885
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a hand-configured Firefox and I like it that way.  Today's "home-manager switch" brought in #91724 and now all my add-ons are disabled, I see "Your browser is being managed by your organization" in the preferences, and I cannot reinstall add-ons by hand.

**To Reproduce**
1. Have an existing Firefox profile with add-ons
2. Do not have any Nix-side Firefox configuration
3. Update to the latest Nixpkgs Firefox version

**Expected behavior**
Refrain from destroying user's existing Firefox config?

**Notify maintainers**
@Luis-Hebendanz @Mic92 @eyJhb 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-56-generic, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(nix): `"nixpkgs-20.09pre228453.dcb64ea42e6"`
 - channels(michaell): `"home-manager, nixpkgs-21.03pre256389.555641c5046"`
 - nixpkgs: `/home/michaell/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: applications.networking.browsers.firefox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105885
