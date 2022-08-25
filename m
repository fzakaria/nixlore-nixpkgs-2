From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: refactor version generation
Date: Thu, 25 Aug 2022 18:19:36 +0000
Message-ID: <179372.c1227612149@nixpkgs.nixlore.dev>
In-Reply-To: <179372@nixpkgs.nixlore.dev>
References: <179372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179372#issuecomment-1227612149
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh hello! I didn't intentionally close this but was instead pruning branches in my nixpkgs fork. But I am sort of glad that it got your attention. :P

Glad it got on my radar as well, it's great to see the optifine package being automated a bit more. I'll make sure to merge your contributions swiftly when you open up a new PR :)

> I see. That's interesting because I was borrowing the idea from chromium here which uses lib.importJson.

Ah, it seems like I was wrong. It turns out `importJSON` purely uses builtins, no IFD. `nix eval --impure --option allow-import-from-derivation false --expr '(import <nixpkgs> { }).lib.importJSON ./foo.json'` works fine, so the method you used isn't an issue.

> Yes, I am busy at the moment but am willing to figure this out later this week or so. I will open another PR mentioning this one when it's done. :D

Sounds good 👍
