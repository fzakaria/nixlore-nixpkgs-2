From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sat, 28 May 2022 12:15:50 +0000
Message-ID: <172660.c1140249600@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1140249600
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👍🏻 I've run into this as well, but had no idea what's the cause. Is there a way to opt out of compression for now?

It's not an exposed option, only conditional on the version of the kernel. I would blame NVIDIA for this bug despite the lack of investigation.
