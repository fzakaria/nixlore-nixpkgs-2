From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Thu, 07 Jul 2022 18:53:13 +0000
Message-ID: <178171.c1178076958@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1178076958
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to come from https://sourcegraph.com/github.com/qt/qtwebengine@126584f52e883a8caaacb79c34e9e0779260d61f/-/blob/cmake/Functions.cmake?L1226-1229&subtree=true which uses `/bin/bash` in the shebang which won't exist in a build.
