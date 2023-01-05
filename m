From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Thu, 05 Jan 2023 12:32:20 +0000
Message-ID: <208939.c1372158472@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#issuecomment-1372158472
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this section in the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies) I should be able to get rid of the following error by correctly managing the wrapping of the application.

However, the tests for `orange3` still fail:

     > qt.plugin: Could not find the Qt platform plugin "xcb" in ""
     > This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
     >
     > Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
     >
     > /nix/store/dvgjig1ny83n264fgdkrc3y1hiw55cq7-setuptools-check-hook/nix-support/setup-hook: line 4:  2190 Aborted                 (core dumped) /nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/bin/python3.10 nix_run_setup test
