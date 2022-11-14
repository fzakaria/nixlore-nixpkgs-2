From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-viewer: migrate to libsoup_3
Date: Mon, 14 Nov 2022 09:14:40 +0000
Message-ID: <201098.r1178685662@nixpkgs.nixlore.dev>
In-Reply-To: <201098@nixpkgs.nixlore.dev>
References: <201098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201098#pullrequestreview-1178685662
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think it's a good idea to migrate to libsoup_3 when upstream hasn't completed the transition yet.

https://gitlab.com/virt-viewer/virt-viewer/-/issues/88

Unlike regular distros, we have the luxury of allowing multiple versions of libsoup in the system. I don't see why we need to patch that.

If there is a good reason, it needs to go in the commit message.
