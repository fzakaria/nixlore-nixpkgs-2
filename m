From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Tue, 21 Dec 2021 19:36:18 +0000
Message-ID: <150801.c999042130@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-999042130
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I propose to go forward for now and change the recursion implementation -- this will allow `(postgresql.override { jitSupport = true; }).pkgs.postgis`, among other things.

Do you have an opinion on whether/how to implement tests?
