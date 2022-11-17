From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Thu, 17 Nov 2022 10:06:50 +0000
Message-ID: <201359.r1184010271@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#pullrequestreview-1184010271
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I believe this PR is good as it is now.  The variable is there.

I've also been using this PR on pure X11 since the moment it was open.  The wayland variant has been heavily tested by other nixers for a long time, so it's not anything new.

The variable override sounds sufficient at this point, as so far there's no evidence that it would be commonly needed and it works across all the packages using the wrapper.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
