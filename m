From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Fri, 26 Mar 2021 10:41:34 +0000
Message-ID: <117656.r621990502@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#pullrequestreview-621990502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> As wayland is the future anyway, it really doesn't make sense to not have the wayland support tools built with libxkbcommon.

Could you go a bit more into why this is required? See https://github.com/NixOS/nixpkgs/pull/110693#issuecomment-766355465. The `withWaylandSupport` "flag" might have a bad name, this is only required for that debugging subcommmand. I'm already happily using `libxkbcommon` on Wayland.
