From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Wed, 11 Aug 2021 11:22:51 +0000
Message-ID: <133414.c896744587@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896744587
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to put back `pkgs.vaapiIntel` and `pkgs.intel-ocl`, and still could not reproduce the issue. So, likely, the cause was just in the Intel driver.

I am not sure I need OpenCL, but i would like to have it just in case.

Would you recommend any benchmarks to test different configurations? I ran `glmark2`, and it semed like removing `pkgs.vaapiIntel` and `pkgs.intel-ocl` slightly improved the score (with `modesetting` driver without `intel`).
