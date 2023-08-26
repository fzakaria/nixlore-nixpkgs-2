From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard sync broken with both `xpra` and `xrdp`
Date: Sat, 26 Aug 2023 09:55:43 +0000
Message-ID: <250533.c1694246480@nixpkgs.nixlore.dev>
In-Reply-To: <250533@nixpkgs.nixlore.dev>
References: <250533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250533#issuecomment-1694246480
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clipboard works for me on `xpra` but it does not work on `xrdp`.  I also see this in logs:
```
rugp. 26 07:16:11 adomas-jatuzis-nixos xrdp-sesman[131513]: [ERROR] sesman_data_in: scp_process_msg failed
rugp. 26 07:16:11 adomas-jatuzis-nixos xrdp-sesman[131513]: [ERROR] sesman_main_loop: trans_check_wait_objs failed, removing trans
```
