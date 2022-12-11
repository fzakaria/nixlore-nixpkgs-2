From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: 3.9.2 -> 3.9.6
Date: Sun, 11 Dec 2022 21:58:03 +0000
Message-ID: <205581.c1345667531@nixpkgs.nixlore.dev>
In-Reply-To: <205581@nixpkgs.nixlore.dev>
References: <205581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205581#issuecomment-1345667531
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add

```
  sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
```

to the `meta` section please? Looks like we missed this one...

(edit: added `lib.` prefix)
