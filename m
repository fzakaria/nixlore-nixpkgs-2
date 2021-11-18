From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: core dump when running systemd service
Date: Thu, 18 Nov 2021 02:01:57 +0000
Message-ID: <146441.c972432040@nixpkgs.nixlore.dev>
In-Reply-To: <146441@nixpkgs.nixlore.dev>
References: <146441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146441#issuecomment-972432040
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about manually run the `ExecStart` line from your `systemd cat borgmatic` output?
Does the program still crashed?
