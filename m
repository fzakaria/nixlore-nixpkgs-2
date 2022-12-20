From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename lib.optional and lib.optionals
Date: Tue, 20 Dec 2022 02:28:18 +0000
Message-ID: <206963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206963
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The naming of `lib.optional` and `lib.optionals` are confusing and inconsistent with other `lib.optional*` functions. 

My suggestion would be to rename:
- `optional` to `optionalSingleton`
- `optionals` to `optionalList`

and deprecate `optional` and `optionals` in the future

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206963
