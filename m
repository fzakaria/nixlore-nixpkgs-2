From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd fails to build since systemd 246 upgrade
Date: Sun, 30 Aug 2020 10:18:56 +0000
Message-ID: <96663.c683402376@nixpkgs.nixlore.dev>
In-Reply-To: <96663@nixpkgs.nixlore.dev>
References: <96663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96663#issuecomment-683402376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, systemd renamed the pkg-config variables https://github.com/systemd/systemd/commit/4908de44b0a0409f84a7cdc5641b114d6ce8ba03 so this commit no longer works:

https://github.com/fwupd/fwupd/commit/463db5162fe4f6fea417973ff95a44ed51ec6402
