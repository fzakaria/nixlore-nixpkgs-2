From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla: compatibility issues with NSM (because of double wrapping?)
Date: Sat, 27 Mar 2021 17:48:31 +0000
Message-ID: <117781.c808768856@nixpkgs.nixlore.dev>
In-Reply-To: <117781@nixpkgs.nixlore.dev>
References: <117781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117781#issuecomment-808768856
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People confirmed that the bug is due to `--with-appname` that should be set to `carla` directly (or one must remove the double wrap to ensure `$0` is carla).
