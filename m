From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Sun, 01 Oct 2023 15:54:58 +0000
Message-ID: <258371.c1742122403@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1742122403
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try this with systemd's `log_level` set to debug? Either boot with `systemd.log_level=debug`, or run `systemctl log-level debug` before starting the service.
