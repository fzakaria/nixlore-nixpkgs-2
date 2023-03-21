From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Tue, 21 Mar 2023 09:50:55 +0000
Message-ID: <222187.r1350047088@nixpkgs.nixlore.dev>
In-Reply-To: <222187@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#pullrequestreview-1350047088
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could see recommending that to someone on stable who needs newer firmware for a new laptop and would be very confused why it would not work.

Since overriding requires some tinkering and reading the actual code anyways, I don't see how people could not see the FOD except if they are new to Nix and then they will learn something. After pondering about it some more, I don't think the UX issue justifies this change. This is what FODs are for after all.

If somebody ends up merging this PR, remove me from maintainers and add yourself instead.
