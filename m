From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 13:52:03 +0000
Message-ID: <108627.c756128792@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-756128792
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree a flawed implementation could cause crashes even when the feature isn't used. 
However I've used an MPTCP-enabled kernel (linux_mptcp_5_9) for many weeks now on all my servers with many thousands of TCP connections, and I haven't seen any crashes.
Also Arch Linux and even RHEL enable it in their default kernel.
