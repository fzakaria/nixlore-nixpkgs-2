From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs spyder - ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
Date: Sat, 03 Oct 2020 10:08:23 +0000
Message-ID: <99455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99455
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
```
/build/spyder-4.1.4/dist /build/spyder-4.1.4
Processing ./spyder-4.1.4-py3-none-any.whl
Requirement already satisfied: python-language-server[all]<1.0.0,>=0.34.0 in /nix/store/h2rprwgrqdglxzw4fadhb3rv0p21lpyq-python3.8-python-language-server-0.34.1/lib/python3.8/site-packages (from spyder==4.1.4) (0.34.1)
Requirement already satisfied: diff-match-patch>=20181111 in /nix/store/sbd22vvkhxz14dh90hxz171fwwk562zb-python3.8-diff-match-patch-20200713/lib/python3.8/site-packages (from spyder==4.1.4) (20200713)
Requirement already satisfied: pyxdg>=0.26; platform_system == "Linux" in /nix/store/cmkq3ph00p3dpxqhcr9110nl1zb61v3b-python3.8-pyxdg-0.26/lib/python3.8/site-packages (from spyder==4.1.4) (0.26)
Requirement already satisfied: sphinx>=0.6.6 in /nix/store/w9y09f8kph76l1jw6vnqsafkphzir310-python3.8-sphinx-3.0.3/lib/python3.8/site-packages (from spyder==4.1.4) (3.0.3)
Requirement already satisfied: pygments>=2.0 in /nix/store/k7nfysq91j7fflkk99jfp1nbibl22lza-python3.8-Pygments-2.6.1/lib/python3.8/site-packages (from spyder==4.1.4) (2.6.1)
Requirement already satisfied: pickleshare>=0.4 in /nix/store/2qrgb7l8jc288dsx779iw7kb47x54dmd-python3.8-pickleshare-0.7.5/lib/python3.8/site-packages (from spyder==4.1.4) (0.7.5)
Requirement already satisfied: qtawesome>=0.5.7 in /nix/store/kmgxcib5jqxi1bxgxnq6i17zbhfv8sxq-python3.8-QtAwesome-0.7.2/lib/python3.8/site-packages (from spyder==4.1.4) (0.7.2)
Requirement already satisfied: chardet>=2.0.0 in /nix/store/b89babrahxcn4r320viqhjvp07sa339l-python3.8-chardet-3.0.4/lib/python3.8/site-packages (from spyder==4.1.4) (3.0.4)
Requirement already satisfied: pylint>=1.0 in /nix/store/dfvlfqsar1xxr38fzxjm237g8c6bbdq8-python3.8-pylint-2.5.3/lib/python3.8/site-packages (from spyder==4.1.4) (2.5.3)
Requirement already satisfied: cloudpickle>=0.5.0 in /nix/store/1f9sslkqv5lyi08ysb19ba0zp3dkv9n0-python3.8-cloudpickle-1.5.0/lib/python3.8/site-packages (from spyder==4.1.4) (1.5.0)
Requirement already satisfied: qtconsole>=4.6.0 in /nix/store/ab4iisn29ihdqfzrkqg0lxy5cclin079-python3.8-qtconsole-4.7.6/lib/python3.8/site-packages (from spyder==4.1.4) (4.7.6)
Requirement already satisfied: atomicwrites>=1.2.0 in /nix/store/i8jna32iahdf0nss291q9g9c6lvaljfx-python3.8-atomicwrites-1.4.0/lib/python3.8/site-packages (from spyder==4.1.4) (1.4.0)
Requirement already satisfied: pyqt5; python_version >= "3" in /nix/store/bzqj563g50wws2f4jg8aspjpqvqrwd2a-python3.8-PyQt5-5.14.2/lib/python3.8/site-packages (from spyder==4.1.4) (5.14.2)
Requirement already satisfied: numpydoc>=0.6.0 in /nix/store/5kqr1aqw89bwwrv5sja6ip14i6jbjlni-python3.8-numpydoc-1.1.0/lib/python3.8/site-packages (from spyder==4.1.4) (1.1.0)
Requirement already satisfied: pexpect>=4.4.0 in /nix/store/hvxf589a3msrdvdii8x02b4scb3a3v6g-python3.8-pexpect-4.8.0/lib/python3.8/site-packages (from spyder==4.1.4) (4.8.0)
Requirement already satisfied: watchdog in /nix/store/kzyg18c3j7kjbi3sbshd957m710djfg3-python3.8-watchdog-0.10.3/lib/python3.8/site-packages (from spyder==4.1.4) (0.10.3)
ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
ERROR: No matching distribution found for parso==0.7.0 (from spyder==4.1.4)
builder for '/nix/store/rl5zli8wikd3wy6mrak2s3kif734pd6p-python3.8-spyder-4.1.4.drv' failed with exit code 1
error: build of '/nix/store/rl5zli8wikd3wy6mrak2s3kif734pd6p-python3.8-spyder-4.1.4.drv' failed

```
the version parso==0.7.0 does not exist in nixpkgs/20.09/20.03

**To Reproduce**

`nix-env -iA nixpkgs.spyder`

**Expected behavior**

should install spyder

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@gebner

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.9, NixOS, 20.03.2652.076c67fdea6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(ae): `"OsUnstable-21.03pre243854.2a14d21224f, NxUnstable-21.03pre243968.2a35f664394, home-manager-20.03, nixos-20.03.3002.773ef5ae783"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99455
