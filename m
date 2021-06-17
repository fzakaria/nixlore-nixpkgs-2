From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drogon: init at 1.6.0
Date: Thu, 17 Jun 2021 14:50:45 +0000
Message-ID: <127117.rc653640660@nixpkgs.nixlore.dev>
In-Reply-To: <127117.rc653166147@nixpkgs.nixlore.dev>
References: <127117@nixpkgs.nixlore.dev> <127117.rc653166147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127117#discussion_r653640660
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/no_cmake_test.patch b/pkgs/development/libraries/drogon/no_cmake_test.patch
> @@ -0,0 +1,42 @@
> [...]
> +-  if [ ! -f "Debug\drogon_test.exe" ]; then
> +-      echo "Failed to build drogon_test"
> +-      exit -1
> +-  fi
> +-fi
> +-
> + cd ../../
> + rm -rf drogon_test

How does this patch make `test.sh` irrelevant?  It still does integration testing and it runs `drogon_ctl` a few times with different arguments to make sure it works right.
