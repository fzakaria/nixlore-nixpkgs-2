From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Mon, 15 Jan 2024 18:04:14 +0000
Message-ID: <247118.c1892597106@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#issuecomment-1892597106
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally this looks good to me, too. :)

I agree that tests would be great but maybe hard to implement properly. I've noticed some minor details that we can address later if required, for example it is always opening firewall ports right now. I do intend to give this a try soon, so if I notice anything else I'll probably make a small fixup PR.

This also currently modifies the 23.11 release notes, not sure whether that would be a problem for merging.
