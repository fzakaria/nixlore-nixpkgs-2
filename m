From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx SSL stapling fails when service starts before network is online
Date: Tue, 10 May 2022 14:47:03 +0000
Message-ID: <112001.c1122495747@nixpkgs.nixlore.dev>
In-Reply-To: <112001@nixpkgs.nixlore.dev>
References: <112001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112001#issuecomment-1122495747
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just bumped into this. No error about ssl_stapling being ignored is issued when restarting the nginx service. But the error is reported on reboot.
