From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 21:43:00 +0000
Message-ID: <121226.c830417010@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830417010
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just made some changes to the module to make it possible to configure the compositor. I think `programs.phosh` is better than `services.xserver.desktopManager.phosh` as it may be common to be started directly without a display manager, in line with `programs.sway`.
