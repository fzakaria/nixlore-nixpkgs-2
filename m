From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernels 2021-06-18
Date: Tue, 22 Jun 2021 09:02:32 +0000
Message-ID: <127428.c865774883@nixpkgs.nixlore.dev>
In-Reply-To: <127428@nixpkgs.nixlore.dev>
References: <127428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127428#issuecomment-865774883
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a back-port is applied will it replace the existing `mirror://kernel/linux/kernel/v5.x/linux-X.Y.Z.tar.xz` file and require we update our `sha256`s, or just result in a new minor release?

I'm guessing we want it back-ported to all 3 that the patch is applied to: `5.4`, `5.10`, and `5.12`?
