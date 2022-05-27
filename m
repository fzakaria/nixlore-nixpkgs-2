From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: remove dependencies: qtbase qtwayland
Date: Fri, 27 May 2022 14:26:03 +0000
Message-ID: <174946.c1139670758@nixpkgs.nixlore.dev>
In-Reply-To: <174946@nixpkgs.nixlore.dev>
References: <174946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174946#issuecomment-1139670758
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clean separation between the hook which runs on the buildPlatform, and qtbase on the hostPlatform would also make cross compilations eaiser, without having to deal with splicing and friends.
