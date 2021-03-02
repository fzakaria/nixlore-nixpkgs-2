From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qtah*: Fix build and mark as unbroken
Date: Tue, 02 Mar 2021 07:58:48 +0000
Message-ID: <114791.c788701404@nixpkgs.nixlore.dev>
In-Reply-To: <114791@nixpkgs.nixlore.dev>
References: <114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114791#issuecomment-788701404
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also found hoppy-runtime, and hoppy-docs which also can be made "unbroken". Gosh searching in the huge yaml list is the new hardest problem in CS.

> Is it proper to add wrapQtAppsHook or use dontWrapQtApps for Qt libraries? The manual doesn't say, and qtah-cpp-qt5 and qtah-qt5 only have Qt libraries, not executables. qtah-examples has an executable. (And yes, it doesn't look simple to add dontWrapQtApps to the derivation...)

> How much does it matter whether wrapQtAppsHook is in nativeBuildInputs in particular? Here and also in my repo's qtah-examples derivation, buildDepends seems to work but that makes it end up in propagatedBuildInputs instead. It doesn't seem like there's a perfect fit for nativeBuildInputs though (buildTools perhaps).

I have no idea what I'm doing to be honest :D I just chose path of the least resistance to kick start it. Anyone any suggestions? If not I will later look around qt things in nixpkgs to see if there is anything better we can do. Anyway I think `nativeBuildInputs` should work. Let me try that.
