From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch: 2.6.0 -> 2.7.0
Date: Sat, 06 May 2023 13:36:20 +0000
Message-ID: <230115.c1537144105@nixpkgs.nixlore.dev>
In-Reply-To: <230115@nixpkgs.nixlore.dev>
References: <230115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230115#issuecomment-1537144105
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add to `meta`

```
sourceProvenance = with lib.sourceTypes; [
  binaryBytecode
  binaryNativeCode
];
```

then please.
