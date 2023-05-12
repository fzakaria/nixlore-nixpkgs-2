From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Fri, 12 May 2023 19:18:18 +0000
Message-ID: <230674.c1546173891@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1546173891
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for chiming in, very help- and insightful! As a non-native speaker I'm having a bit of trouble "deciphering" the preferred approach from the comments above and kindly request a vote on the issue:

🚀  Change `pname` to `authenticator-helper` and `version` to `0.1.0` and accept a useless output path is generated

👀  add `substituteInPlace` to change the `yubikey-manager` in `pyproject.toml` the `postPatch` phase.

A question about approach :eyes: I have is: Would a change in [`pyproject.toml`](https://github.com/Yubico/yubioath-flutter/blob/main/helper/pyproject.toml) be sufficient or would [`poetry.lock`](https://github.com/Yubico/yubioath-flutter/blob/main/helper/poetry.lock) also need to be changed? If yes, what's the best way to deal with the [referenced hashes](https://github.com/Yubico/yubioath-flutter/blob/main/helper/poetry.lock#L693-L694)?
