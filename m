From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: unstable-2022-08-01 -> 0.2.7
Date: Fri, 19 Aug 2022 08:49:36 +0000
Message-ID: <187245.c1220420651@nixpkgs.nixlore.dev>
In-Reply-To: <187245@nixpkgs.nixlore.dev>
References: <187245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187245#issuecomment-1220420651
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Only thing I managed to overlook in the last PR was the mixup between Nord and Dracula variants.
```diff
-illegalMix = !(lib.elem "nord" tweaks) && !(lib.elem "dracula" tweaks);
+illegalMix = (lib.elem "nord" tweaks) && (lib.elem "dracula" tweaks);
```

I'd be grateful if you could also include this fix.
