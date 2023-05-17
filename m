From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpsoffice: don't need wrapGAppsHook nor wrapQtAppsHook & use autoPatchelfIgnoreMissingDeps
Date: Wed, 17 May 2023 05:19:42 +0000
Message-ID: <232244.c1550750325@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244#issuecomment-1550750325
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 forgot to test :( https://github.com/NixOS/nixpkgs/compare/21dee4c7115f1f8d8b7d0dac4ec20ea73eaa2599..0293e7f20dee19e0f9a694783f8adf449539d770

` dontWrapQtApps = true;` is still needed because qtbase is one of `buildInputs`
