From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Thu, 29 Jun 2023 14:35:18 +0000
Message-ID: <226867.c1613296481@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1613296481
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please @yswtrue the run of the command `QT_QPA_PLATFORM=xcb strace -f -v genymotion -o genymotion.log` ?
And uploads the logs to a GitHub Gist.
If you can't or are busy, let me know, I'll try to reproduce inside a VM and investigate.
