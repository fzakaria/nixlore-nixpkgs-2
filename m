From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: 1.9.0 -> 1.9.4
Date: Sat, 23 Jul 2022 22:37:12 +0000
Message-ID: <178129.c1193198241@nixpkgs.nixlore.dev>
In-Reply-To: <178129@nixpkgs.nixlore.dev>
References: <178129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178129#issuecomment-1193198241
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally tested the thing, everything seems right at first sight. Today when deploying in production. We noticed that there was an issue. I asked in the hedgedoc matrix and our build procedure is wrong. We have to use yarn instead of npm. I tried to do it, but I have the same issue locally. Help is very welcome at https://github.com/NixOS/nixpkgs/pull/182607
