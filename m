From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc32c: don't install gtest
Date: Tue, 09 Aug 2022 13:56:38 +0000
Message-ID: <185779.c1209417401@nixpkgs.nixlore.dev>
In-Reply-To: <185779@nixpkgs.nixlore.dev>
References: <185779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185779#issuecomment-1209417401
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been in GTest since 2018: https://github.com/google/googletest/commit/aff0379441a392d618ec87b6d55a29070e97eaf1

crc32c tries to turn this off as well, but the casing is wrong so it has no effect: https://github.com/google/crc32c/blob/main/CMakeLists.txt#L314
