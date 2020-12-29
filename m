From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add hyperv driver
Date: Tue, 29 Dec 2020 08:37:42 +0000
Message-ID: <94599.c751996369@nixpkgs.nixlore.dev>
In-Reply-To: <94599@nixpkgs.nixlore.dev>
References: <94599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94599#issuecomment-751996369
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth verifying that libvirt's hyperv driver actually works before merging. I tried to do this (with a Windows 10 guest running Hyper-V), but I was unable to successfully enable Hyper-V on the guest. (It got stuck in automatic repair)
