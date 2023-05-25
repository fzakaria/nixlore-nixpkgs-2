From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PPSSPP-Qt missing app icon
Date: Thu, 25 May 2023 20:14:19 +0000
Message-ID: <234056.c1563453121@nixpkgs.nixlore.dev>
In-Reply-To: <234056@nixpkgs.nixlore.dev>
References: <234056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234056#issuecomment-1563453121
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/23431373/89bbeb66-1fe2-4787-9e5b-9bc4d70a8da0)

There should be `share/icons/hicolor/<resolution>/apps/ppsspp.<format>`. Upstream has a `icons/hicolor/` directory which can be copied over as-is in the custom `installPhase`: https://github.com/hrydgard/ppsspp/tree/v1.15.3/icons/hicolor
