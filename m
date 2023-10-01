From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord,mailspring: mark as insecure (CVE-2023-4863)
Date: Sun, 01 Oct 2023 07:43:48 +0000
Message-ID: <258217.c1741992914@nixpkgs.nixlore.dev>
In-Reply-To: <258217@nixpkgs.nixlore.dev>
References: <258217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258217#issuecomment-1741992914
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide a little more context on mailspring I looked at their current version of Electron, and it runs 17.4.0 with an 8-month-old open PR with an attempt to upgrade to 22.x. Foundry376/Mailspring#2449

When googling the Electron version [17.x](https://releases.electronjs.org/releases/stable?version=17&page=1) it becomes apparent that it has numerous vulnerabilities.
