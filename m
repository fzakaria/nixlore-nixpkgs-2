From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Mon, 27 Mar 2023 14:08:26 +0000
Message-ID: <221229.c1485173651@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1485173651
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR as suggested in https://github.com/NixOS/nixpkgs/pull/174946

```diff
   buildInputs = [
     qt6.qtbase
+    qt6.qtwayland
   ];
```

With that diff, the repro I had above now launches anki without having to make any other changes (no need to add qt6.qtwayland to my environment, nor to set any environment variables or so on).

I think this should take care of the wayland issues if any of you who were running into them would like to double check.
Thanks for reporting those problems!
