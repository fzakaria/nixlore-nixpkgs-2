From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.8.1 -> 5.8.7
Date: Sun, 06 Sep 2020 09:33:04 +0000
Message-ID: <97038.c687738818@nixpkgs.nixlore.dev>
In-Reply-To: <97038@nixpkgs.nixlore.dev>
References: <97038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97038#issuecomment-687738818
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a trivial way of doing that?

The build failures all sound like out-of-tree modules that I wouldn't expect to be compatible with 5.8 yet though. (The popular ones (ZFS and Nvidia) both work however).

Perhaps we should declare which ABIs each module are compatible with so that nobody even attempts to build them for incompatible kernels.
