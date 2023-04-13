From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use vendored vulkan-headers to fix build
Date: Thu, 13 Apr 2023 13:33:04 +0000
Message-ID: <225985.c1506972915@nixpkgs.nixlore.dev>
In-Reply-To: <225985@nixpkgs.nixlore.dev>
References: <225985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225985#issuecomment-1506972915
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like there was an upstream commit to disable using the system vulkan headers, so looks like this is the best approach: https://github.com/flightlessmango/MangoHud/pull/975
