From: "Pherrara" <Pherrara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distrobox and GUI apps
Date: Sun, 31 Dec 2023 01:36:27 +0000
Message-ID: <208817.c1872643911@nixpkgs.nixlore.dev>
In-Reply-To: <208817@nixpkgs.nixlore.dev>
References: <208817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208817#issuecomment-1872643911
X-GitHub-Login: Pherrara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hit this too, in my case the issue was X blocking access from the container.
> 
> distrobox [suggests using](https://github.com/89luca89/distrobox/blob/main/docs/compatibility.md#compatibility-notes) `xhost +si:localuser:$USER` on the host to grant access. I'm not sure if this is the best way to grant access to the container, but it seems to work for me.

Thanks, fixed the issue for me.
