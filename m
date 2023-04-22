From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Change self to finalAttrs
Date: Sat, 22 Apr 2023 14:57:02 +0000
Message-ID: <227459.c1518679504@nixpkgs.nixlore.dev>
In-Reply-To: <227459@nixpkgs.nixlore.dev>
References: <227459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227459#issuecomment-1518679504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Was there any discussion of this anywhere ? If there is a consensus I dont mind but one could see "self" in overlays, and I prefer it because it's shorter to type.  The fact there are already so many self may hint at this. It's tough to search for "self" though as it may refer to something else:
 ```
 ➜ rg -l finalAttrs | wc -l
269
➜ rg -l self | wc -l      
1420
```
