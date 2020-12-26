From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Convince upstream packages to use pkg-config
Date: Sat, 26 Dec 2020 17:15:08 +0000
Message-ID: <107647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107647
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a good technical solution to https://github.com/NixOS/nixpkgs/issues/51176, namely packages that ship configuration executables or scripts. But, we could try to convince upstream packages to use pkg-config on a large scale. Maybe we can this into some sort of game or something, or a multi-distro project?

- [ ] Kerberos
  - Old attempt http://kerberos.996246.n3.nabble.com/Installing-pkg-config-files-for-krb5-td26880.html
  - applied https://github.com/krb5/krb5/commit/c5e826e6071bc1ba5208f4ea6997d1952114e27a
  - Downstream usage:
     - [x] openssh: https://github.com/openssh/openssh-portable/pull/219

Please edit this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107647
