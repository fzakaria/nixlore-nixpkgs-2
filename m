From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: 2.8.7 -> 2.8.13
Date: Sun, 11 Jun 2023 13:45:19 +0000
Message-ID: <228937.c1586173370@nixpkgs.nixlore.dev>
In-Reply-To: <228937@nixpkgs.nixlore.dev>
References: <228937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228937#issuecomment-1586173370
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a header-only library and the only user is draco, which is not compatible with the more recent updates. Maybe it would make sense to drop the standalone package and just inline it into draco...

@wegank got an opinion on this, since you did the previous upgrade?
