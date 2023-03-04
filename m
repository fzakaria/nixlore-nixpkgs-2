From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan fixes
Date: Sat, 04 Mar 2023 22:16:04 +0000
Message-ID: <219580.c1454904447@nixpkgs.nixlore.dev>
In-Reply-To: <219580@nixpkgs.nixlore.dev>
References: <219580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219580#issuecomment-1454904447
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the test randomly fails when ipsec.service is started before the static route is up and is never considered later.
I re-run the tests multiple times and I couldn't reproduce the previous failures anymore.
