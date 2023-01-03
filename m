From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Tue, 03 Jan 2023 19:38:37 +0000
Message-ID: <208269.c1370153853@nixpkgs.nixlore.dev>
In-Reply-To: <208269@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#issuecomment-1370153853
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*(Note that although that PR was a followup to systemd/systemd#25710, it is not required, because NixOS currently doesn't use the cmdline for root and usrt. But `systemd-fsck` is generated differently for root and usr solely based on the mountpoint path rather than whether they were provided by the cmdline.)*
