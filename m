From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: unset _LIBCPP_USE_AVAILABILITY_APPLE
Date: Sun, 19 Dec 2021 16:45:40 +0000
Message-ID: <151151.c997423476@nixpkgs.nixlore.dev>
In-Reply-To: <151151@nixpkgs.nixlore.dev>
References: <151151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151151#issuecomment-997423476
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's pull the trigger on this. The issue affects compilation with never standards, so users will definitely be affected if we don't fix it now.
