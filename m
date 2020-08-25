From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Tue, 25 Aug 2020 08:39:12 +0000
Message-ID: <91749.c679888995@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-679888995
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the IOCTL error for me was a mismatch between the tools version and the kernel version. When kernel was newer than tools this error was persistent, when updated to tools it went away.
