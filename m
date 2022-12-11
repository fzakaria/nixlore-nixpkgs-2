From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust cargo building dufs hang on macos
Date: Sun, 11 Dec 2022 10:49:03 +0000
Message-ID: <205620.c1345519608@nixpkgs.nixlore.dev>
In-Reply-To: <205620@nixpkgs.nixlore.dev>
References: <205620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205620#issuecomment-1345519608
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the building process is in zombie state. (the __Z__ flag)
```console
91188 monson      24   0 36.2G 11912 ?   0.0  0.1  0:36.00 │     │     ├─ nix-env -i dufs -vvv -f .
91238 monson      32   0     0     0 Z   0.0  0.0  0:00.00 │     │     │  └─ bash
```
