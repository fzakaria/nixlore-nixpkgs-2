From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Thu, 12 Dec 2024 06:31:11 +0000
Message-ID: <180102.c2537926846@nixpkgs.nixlore.dev>
In-Reply-To: <180102@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#issuecomment-2537926846
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change looks good to me because it provides a quick way to see how many threads rtkit thinks should be RT.

Despite all the debug logging, rtkit still fails to do its one job on my system (see heftig/rtkit#13).

I don't think it's too important exactly how the sd-notify socket is bind-mounted into a chroot.
