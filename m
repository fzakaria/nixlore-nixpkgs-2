From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sun, 11 Dec 2022 18:02:17 +0000
Message-ID: <203171.r1212732258@nixpkgs.nixlore.dev>
In-Reply-To: <203171@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#pullrequestreview-1212732258
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Firstly, with regards to the commit messages:

```diff
- nixos/zfs: Ensure pool has datasets to decrypt
+ nixos/zfs: ensure pool has datasets to decrypt

(Maybe adding a description similar to the PR description would be a good idea? *shrugs*)

- nixos/tests/zfs: Test requestEncryptionCredentials as a list.
+ nixos/tests/zfs: test requestEncryptionCredentials as a list
```

Secondly, I'm admittedly a bit confused with some of the changes in the test... would it make sense to split them into the requestEncryptionCredentials changes, and then the Samba ones? Or however else it would make sense?

Let me know if these suggestions are misguided. 😅
