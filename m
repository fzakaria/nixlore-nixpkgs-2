From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailutils: 3.12 -> 3.14
Date: Sun, 06 Feb 2022 20:48:31 +0000
Message-ID: <158397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158397
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: mailutils

current version: 3.12
desired version: 3.14

###### Notify maintainers

maintainers:
@orivej
@vrthra

###### Note for maintainers

Please tag this issue in your PR.

I think smartd requires a more recent version to mail.
```
2021-10-23: There is a security issue if smartd is used conjunction with GNU mailutils < 3.13. See ticket [#1535](https://www.smartmontools.org/ticket/1535) for details and various possible fixes.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158397
