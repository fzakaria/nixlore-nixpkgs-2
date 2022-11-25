From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd loads graphics driver too late
Date: Fri, 25 Nov 2022 16:02:05 +0000
Message-ID: <202846.c1327656738@nixpkgs.nixlore.dev>
In-Reply-To: <202846@nixpkgs.nixlore.dev>
References: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846#issuecomment-1327656738
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there has to be a fix, I think it's the kernel VT infrastructure's responsibility to either persist the vconsole states across the driver load, or inform udev of the change in order to trigger a reload.
