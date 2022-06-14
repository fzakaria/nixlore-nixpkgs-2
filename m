From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Tue, 14 Jun 2022 20:52:54 +0000
Message-ID: <173794.c1155701948@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1155701948
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the above is caused by `plasma-workspace` having changed its `query_qmake` call with `ecm_query_qt` in `CMakeLists.txt`. Adjusting `postPatch` should be enough.

that change already happened in 5.24. good catch. build is currently running locally.

build succeeded.

![image](https://user-images.githubusercontent.com/438976/173694488-f9aa1b0b-b0c9-4dc4-aac6-328dfcd3a593.png)
