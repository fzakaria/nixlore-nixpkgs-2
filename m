From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: qcom-va-driver: init at 1.2.0
Date: Sun, 13 Dec 2026 17:27:26 +0000
Message-ID: <601933.c7676865513@nixpkgs.nixlore.dev>
In-Reply-To: <601933@nixpkgs.nixlore.dev>
References: <601933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601933#issuecomment-7676865513
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to include qcom CDSP support but this will require:

1. Merging Hexagon toolchain
2. Supporting building via system (not "bundled" hexagon_open_access compiled) toolchain (+1 PR to qcom-va-driver)
3. Fixing hardware tests (see: https://github.com/dmfrpro/glymur-hardware/commit/36b13c8f9b4f75fd4f4140c16f078270036b3f23)
4. Merging fastrpc (https://github.com/NixOS/nixpkgs/pull/595228)
