From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Build with Draco support
Date: Wed, 26 Jul 2023 13:47:54 +0000
Message-ID: <245535.c1651846961@nixpkgs.nixlore.dev>
In-Reply-To: <245535@nixpkgs.nixlore.dev>
References: <245535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245535#issuecomment-1651846961
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.5.6 and 1.5.2 *should* be trivially compatible so dropping blender's patch (looks like it only silences some warnings) and modifying the CMakeLists.txt to link the prebuilt version instead would be an interesting option to try. But if that doesn't work ootb then whatever.
