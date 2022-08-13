From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 13 Aug 2022 05:03:57 +0000
Message-ID: <169116.c1213698361@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1213698361
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've added tests for networking and ssh. I think the last two things to do before taking this out of WIP are:

- [ ] OpenVPN support
- [x] Decide whether/how to support automatically configuring interfaces like we do with the scripted initrd.
