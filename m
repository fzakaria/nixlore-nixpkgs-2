From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/firefox: add audio subtest
Date: Sat, 31 Oct 2020 17:39:25 +0000
Message-ID: <102249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102249
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Avoid issue #79310 happening again.

This PR adds a very basic but useful sound check: it sets up a loopback device
as default audio output and records any sound. Then plays a sample sound using
firefox and checks if the sound is recorded back.

###### Things done

- [x] Tested audio currently works
- [x] Tested it can detect audio didn't work before #101314
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102249
base-commit: ec6b0950efcafeb6b431de068a7f61eca7797a85
