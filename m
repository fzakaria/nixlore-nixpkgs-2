From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 19 Oct 2021 20:13:18 +0000
Message-ID: <100057.c947069906@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-947069906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try deleting .cache, often plasma blow out on updates

I am wondering why this is never happening on Debian. I was rocking Debian Unstable for quite a while and never needed to delete the .cache directory.

> I believe this regressed the clock widget of plasma on Xorg.

You are sure that sddm did not switch you to wayland? There the clock is missing for me, not Xorg.
