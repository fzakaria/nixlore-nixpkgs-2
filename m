From: "o8opi" <o8opi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Mon, 30 May 2022 20:11:42 +0000
Message-ID: <160361.c1141452415@nixpkgs.nixlore.dev>
In-Reply-To: <160361@nixpkgs.nixlore.dev>
References: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361#issuecomment-1141452415
X-GitHub-Login: o8opi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed by either using the recommended C version of iotop: `iotop-c`, or  by setting `kernel.task_delayacct` to 1
