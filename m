From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regressions due to a boost bump
Date: Thu, 23 Dec 2021 07:38:18 +0000
Message-ID: <151469.c1000104880@nixpkgs.nixlore.dev>
In-Reply-To: <151469@nixpkgs.nixlore.dev>
References: <151469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151469#issuecomment-1000104880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, what broke it was the update from boost175 to boost177. Fix is in https://github.com/NixOS/nixpkgs/pull/151864 .
