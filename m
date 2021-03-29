From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla: compatibility issues with NSM (because of double wrapping?)
Date: Mon, 29 Mar 2021 07:47:31 +0000
Message-ID: <117781.c809153881@nixpkgs.nixlore.dev>
In-Reply-To: <117781@nixpkgs.nixlore.dev>
References: <117781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117781#issuecomment-809153881
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the PR, I can confirm it solves the problem, thanks again!

However, I'm curious, where can you see this part is done by the python wrapper?  I can't find any reference to `--with-appname` in the nixpkg repository, while carla package definitely has a very similar file [here](https://github.com/falkTX/Carla/blob/main/data/carla). I guess we can continue the discussion [here](https://github.com/NixOS/nixpkgs/pull/117880#discussion_r602938093) since there is already a question about wrappers there.
