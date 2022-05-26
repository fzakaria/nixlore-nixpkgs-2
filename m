From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: needs update from 1.1.3 to 1.1.20
Date: Thu, 26 May 2022 14:01:24 +0000
Message-ID: <174571.c1138611113@nixpkgs.nixlore.dev>
In-Reply-To: <174571@nixpkgs.nixlore.dev>
References: <174571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174571#issuecomment-1138611113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new dependency now needed for syncthingtray - https://github.com/Martchus/qtforkawesome but there's a problem in the logic upstream here:

https://github.com/Martchus/qtforkawesome/blob/v0.0.4/qtforkawesome/CMakeLists.txt

Here's my packaging attempt:

https://github.com/doronbehar/nixpkgs/pull/new/pkg/syncthingtray
