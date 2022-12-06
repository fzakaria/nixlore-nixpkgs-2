From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Tue, 06 Dec 2022 16:15:52 +0000
Message-ID: <194443.c1339620283@nixpkgs.nixlore.dev>
In-Reply-To: <194443@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#issuecomment-1339620283
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

The fix for deprecation warnings has been merged upstream and the package now builds fine one both Linux and macOS:

```
❯ nix-build -A libnfs
/nix/store/8sq1jm7hnw92h90gj7wk656lkfj6giry-libnfs-5.0.2
❯ nix-build -A libnfs --argstr system x86_64-darwin
/nix/store/gzmgzz3v74aifdy4i07yiccq61w7arl5-libnfs-5.0.2
```
