From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 83.0.4103.116 -> 84.0.4147.89
Date: Tue, 14 Jul 2020 21:15:55 +0000
Message-ID: <93149.c658417704@nixpkgs.nixlore.dev>
In-Reply-To: <93149@nixpkgs.nixlore.dev>
References: <93149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93149#issuecomment-658417704
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I opened the PR a bit to early (I always ensure that at least everything before the build phase works). Unfortunately `enable-vdpau-support-for-nvidia.patch` originally contained an old workaround that broke in the meantime. I updated the patch and everything up to the configuration phase works now.
