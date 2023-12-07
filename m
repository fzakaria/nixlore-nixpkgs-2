From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test /boot on ZFS
Date: Thu, 07 Dec 2023 19:11:38 +0000
Message-ID: <223412.c1845952947@nixpkgs.nixlore.dev>
In-Reply-To: <223412@nixpkgs.nixlore.dev>
References: <223412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223412#issuecomment-1845952947
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you prefer a different combination of filesystems? Perhaps ZFS for both / and /boot?
My reasoning for doing it this way is that I want to test both scenarios separately and keep the respective other filesystem as boring as possible.
