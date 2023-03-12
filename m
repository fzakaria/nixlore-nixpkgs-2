From: "chakravala" <chakravala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Cannot save or export patch
Date: Sun, 12 Mar 2023 09:51:41 +0000
Message-ID: <209754.c1465143344@nixpkgs.nixlore.dev>
In-Reply-To: <209754@nixpkgs.nixlore.dev>
References: <209754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209754#issuecomment-1465143344
X-GitHub-Login: chakravala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a user of NixOS, but I happened to find this issue and also found a solution, you are missing `xdg-desktop-portal`: https://github.com/DISTRHO/Cardinal/blob/main/docs/FAQ.md#on-bsdlinuxx11-the-menu-item-save-asexport-does-nothing
