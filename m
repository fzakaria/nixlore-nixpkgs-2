From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: replace glibcLocales through all the system
Date: Fri, 25 Mar 2022 12:26:47 +0000
Message-ID: <164826.c1078981455@nixpkgs.nixlore.dev>
In-Reply-To: <164826@nixpkgs.nixlore.dev>
References: <164826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164826#issuecomment-1078981455
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package is doing it differently, they probably have some reason why they don't want it overridden.

One of such packages is buildFHSUserEnv. I don't think it doesn't want it to be overridden, it just needs the package to be symlinked in the env. But there's no other way to replace glibc-locales in all the FHS-packages without rebuilding overriding and rebuilding them all...
