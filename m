From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: 1475 -> 1495, yuzu-ea: 3702-> 3754
Date: Fri, 14 Jul 2023 07:32:56 +0000
Message-ID: <243304.c1635428972@nixpkgs.nixlore.dev>
In-Reply-To: <243304@nixpkgs.nixlore.dev>
References: <243304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243304#issuecomment-1635428972
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[EA-3737](https://github.com/pineappleEA/pineapple-src/releases/tag/EA-3737) was the last one before vulkan `1.3.256`
I tried building it myself but it fails because of:

https://github.com/pineappleEA/pineapple-src/blob/main/externals/nx_tzdb/CMakeLists.txt#L39
basically trying to fetch the file with timezone data for yuzu.
