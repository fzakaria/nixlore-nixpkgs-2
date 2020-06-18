From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fontconfig: Move deprecated ultimate removals to relevant module
Date: Thu, 18 Jun 2020 21:16:24 +0000
Message-ID: <91065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91065
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was a mistake in https://github.com/NixOS/nixpkgs/pull/61570, this
does not belong to prometheus

Thanks for [bringing this to my attention](https://github.com/NixOS/nixpkgs/pull/61570#commitcomment-39998080), @WilliButz.

###### Things done

- [x] Made sure no syntax was messed up by evaluating a system with this change
- [x] Made sure the removal warning triggers when using the relevant option

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91065
base-commit: 46405e7952c4b41ca0ba9c670fe9a84e8a5b3554
