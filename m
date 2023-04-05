From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Wed, 05 Apr 2023 07:54:42 +0000
Message-ID: <223390.c1497072379@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1497072379
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout and sorry for not getting back to this earlier. I'll still have in mind trying to write a test for this.

> Just so I understand this right: If someone's team uses “stack-2.9.3: hpack-0.35.1” but they themselves get our “stack-2.9.1: hpack-0.35.0” do they still have this problem?

It did somehow become an issue for my workplace, because this causes the original issue but in reverse - I was using a newer hpack(from nix) and someone was using the older one, causing some kind of issues for the other person. However, I currently can't dig out the exact complaints.
