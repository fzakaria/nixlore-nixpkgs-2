From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: Unrecognized git object type: tag
Date: Fri, 26 Feb 2021 07:06:36 +0000
Message-ID: <114439.c786457515@nixpkgs.nixlore.dev>
In-Reply-To: <114439@nixpkgs.nixlore.dev>
References: <114439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114439#issuecomment-786457515
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: object b5637a2a32eefcfbb39f072abbb2e7eab96385ac: zeroPaddedFilemode: contains zero-padded file modes
fatal: fsck error in packed object
fatal: index-pack failed
```

The remote git repository is corrupted and would need a `git fsck`
