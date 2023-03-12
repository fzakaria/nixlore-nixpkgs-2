From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: fix build
Date: Sun, 12 Mar 2023 20:49:07 +0000
Message-ID: <216685.c1465296112@nixpkgs.nixlore.dev>
In-Reply-To: <216685@nixpkgs.nixlore.dev>
References: <216685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216685#issuecomment-1465296112
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are going to install it, I think it should be wrapped. On the other hand, I wouldn't be surprised if there are no actual users of `sptool` from nixpkgs. I only added it because it was easy, not for any specific reason, so perhaps it is simpler to just drop it. Changing the name from `sptool` to `sptool.py` is already a breaking change, so removing it isn't really any worse. That's what I did in https://github.com/NixOS/nixpkgs/pull/204562.
