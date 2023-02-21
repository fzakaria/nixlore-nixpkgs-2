From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Pantheon: default to mutter 42
Date: Tue, 21 Feb 2023 04:57:04 +0000
Message-ID: <196511.c1437857707@nixpkgs.nixlore.dev>
In-Reply-To: <196511@nixpkgs.nixlore.dev>
References: <196511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196511#issuecomment-1437857707
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update:

I really want to land gala 7.0.1 for the following reasons:
- Support for mutter < 42 is removed
- This update [fixes some issues](https://github.com/elementary/gala/blob/7.0.1/data/gala.appdata.xml.in#L15-L40), some of them already happen in 6.3.1
- Some formatting changes (e.g. inline namespace) are done, making picking fixes hard

The release should happen at the end of this month. Regressions can still exists (compared to our heavily patched 6.3.1), specifically when you have multiple display. But since upstream also uses mutter 42 you can now report issues to upstream.

I am skipping mutter 42.8 because I am not confident for [the focus changes](https://gitlab.gnome.org/GNOME/mutter/-/compare/42.7...42.8). There will be [a 42.9 release](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2852) and we will re-visit this.
