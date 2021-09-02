From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 17:42:41 +0000
Message-ID: <136402.c911915895@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911915895
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing it turned out that installing OpenCL support into its own output is not that complicated. I force-pushed my attempt at doing it. Enabling OpenCL support now works by setting `hardware.opengl.extraPackages = [ pkgs.mesa.opencl ];`, the internal `package` option does not need to be modified.
