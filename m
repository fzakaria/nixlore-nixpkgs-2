From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Wed, 25 Jan 2023 16:20:45 +0000
Message-ID: <167994.c1403875185@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1403875185
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked logs, `swtpm` seems to fail with the following message:

```
SWTPM_NVRAM_StoreData: Error (fatal) opening /build/tmppwhki02q/TMP2-00.permall for write failed, No such file or directory
```

Confusingly, it says that even if I touch a file in there, so maybe we invoke it wrongly - or conventions change midway?

cc @ymatsiuk @blitz
