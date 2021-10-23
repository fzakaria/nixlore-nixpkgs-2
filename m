From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pantheon updates 2021-10-22
Date: Sat, 23 Oct 2021 12:28:28 +0000
Message-ID: <142633.c950145312@nixpkgs.nixlore.dev>
In-Reply-To: <142633@nixpkgs.nixlore.dev>
References: <142633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142633#issuecomment-950145312
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the pantheon test timed out ([log from ofborg](https://logs.nix.ci/?key=nixos/nixpkgs.142633&attempt_id=d7c8535d-707d-4481-b1c9-5bd54a39c2b9)) and I just tested this locally:

```
$ cd /path/to/nixpkgs/nixos/tests
$ git checkout e7a1dea4c82fc87c17b8de4adeb1b03e0561b7d5
$ nix-build pantheon.nix
$ git checkout e7a1dea4c82fc87c17b8de4adeb1b03e0561b7d5~
$ nix-build pantheon.nix
```

Not sure if this is related to https://github.com/NixOS/nixpkgs/pull/142207#issuecomment-948912473? 

---

Seems that there is a fix for this soon: https://github.com/NixOS/nixpkgs/pull/142675/files
