From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Fri, 11 Aug 2023 11:17:27 +0000
Message-ID: <247474.c1674585944@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#issuecomment-1674585944
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will take a while, as each LLVM version needs to be changed separately (in order to create proper fixes that don't just satisfy this hook's check but are more thorough)

edit: ~~just found an issue - LLVM actually builds as-is, so the check doesn't work.~~ I checked it the wrong way, it works fine
