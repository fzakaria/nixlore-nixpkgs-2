From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fritzing: Use wrapQtAppsHook
Date: Thu, 28 May 2020 18:24:25 +0000
Message-ID: <89117.c635517825@nixpkgs.nixlore.dev>
In-Reply-To: <89117@nixpkgs.nixlore.dev>
References: <89117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89117#issuecomment-635517825
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't QT's `mkDerivation` be used instead of `wrapQtAppsHook`? As the manual states 

`Qt applications need to be wrapped to find runtime dependencies. If you cannot use mkDerivation or mkDerivationWith above, include wrapQtAppsHook in nativeBuildInputs.`
