From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build after python3Packages updates
Date: Sat, 03 Jul 2021 18:25:04 +0000
Message-ID: <129137.c873449594@nixpkgs.nixlore.dev>
In-Reply-To: <129137@nixpkgs.nixlore.dev>
References: <129137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129137#issuecomment-873449594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt that six had any breaking changes so conan will probably work with newer versions. The pin could be removed in `postPatch`.
