From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bcachefs: unstable-2022-01-12 -> unstable-2022-03-09
Date: Mon, 14 Mar 2022 07:49:45 +0000
Message-ID: <163433.c1066474588@nixpkgs.nixlore.dev>
In-Reply-To: <163433@nixpkgs.nixlore.dev>
References: <163433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163433#issuecomment-1066474588
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I believe keyctl is for this command: `"keyctl link @u @s"`

yes, but why is that needed? `bcachefs unlock` is using a password and no key or something

the documentation does not say to do it. https://bcachefs.org/Encryption/

There is also a change of the disk format that might break things. So we might want to wait for others to test it first.

https://www.patreon.com/posts/new-allocator-63762888?utm_medium=post_notification_email&utm_source=post_link&utm_campaign=patron_engagement
