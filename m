From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20230323.0 -> 20230619.1
Date: Thu, 20 Jul 2023 13:07:58 +0000
Message-ID: <244490.c1643896530@nixpkgs.nixlore.dev>
In-Reply-To: <244490@nixpkgs.nixlore.dev>
References: <244490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244490#issuecomment-1643896530
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thought that this version requires a fix for https://bugreports.qt.io/browse/QTBUG-113484 in Qt 6.5.2. However, Qt 6.5.2 doesn't fix the bug. Instead it's fixed in https://git.jami.net/savoirfairelinux/jami-client-qt/-/commit/5f98f7cdc60d9525ed9ab953b0feb91ca8ed9036. And the bug which actually causes a crash in this version is fixed by the postPatch.
