From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.2.3 -> 2.2.4
Date: Tue, 07 Jul 2020 11:59:01 +0000
Message-ID: <92482.c654806398@nixpkgs.nixlore.dev>
In-Reply-To: <92482@nixpkgs.nixlore.dev>
References: <92482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92482#issuecomment-654806398
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to use our own libshout from a optimization-standpoint? 

That's exactly what is happening. Mixxx uses nix-built libshout, but the older version of it - 2.4.1. If we used newer version, it would be ignored during the build.
