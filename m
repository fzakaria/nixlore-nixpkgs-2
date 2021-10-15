From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 15 Oct 2021 08:06:11 +0000
Message-ID: <141596.c944086865@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-944086865
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd guess max now includes vmx so `max,-vmx` might fix it?
