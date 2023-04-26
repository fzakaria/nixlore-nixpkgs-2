From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: 2.8.3 -> 2.8.8
Date: Wed, 26 Apr 2023 18:49:57 +0000
Message-ID: <221168.c1523891708@nixpkgs.nixlore.dev>
In-Reply-To: <221168@nixpkgs.nixlore.dev>
References: <221168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221168#issuecomment-1523891708
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it's an API break in a patch release it seems :(

It would be trivial to work around in draco but on the other hand I'm not sure if it wouldn't make more sense to just inline the exact revision that draco upstream is referring to in the draco derivation. Particularly since tinygltf is a header-only library anyway.
