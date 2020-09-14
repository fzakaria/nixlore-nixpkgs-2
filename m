From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 15:52:15 +0000
Message-ID: <97951.c692148166@nixpkgs.nixlore.dev>
In-Reply-To: <97951@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#issuecomment-692148166
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other reviewers:

GPG upstream seems to find shared card access controversial because it may (apparently?) allow other apps to interact with a hardware-button security key than the one that requested the operation (GPG), see https://wiki.archlinux.org/index.php/GnuPG#Shared_access_with_pcscd (now linked in the comment).

It seems a legitimate use case to me to make shared card access an optional add-in feature for people who want to trade usability for a changed threat model, so carrying this patch looks sensible to me.
