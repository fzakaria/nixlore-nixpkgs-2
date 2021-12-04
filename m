From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Sat, 04 Dec 2021 15:33:41 +0000
Message-ID: <121247.r823278094@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#pullrequestreview-823278094
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good and makes perfect sense.

While we are at it, would it make sense to also remove

```
environment.etc."reader.conf".source = cfgFile;
```

? I don’t think it serves any purpose and is thus a bit confusing.

Reviewed-by: kirelagin <kirelagin@users.noreply.github.com>
