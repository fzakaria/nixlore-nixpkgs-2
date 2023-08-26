From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Sat, 26 Aug 2023 00:52:06 +0000
Message-ID: <251474.r1596671577@nixpkgs.nixlore.dev>
In-Reply-To: <251474@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#pullrequestreview-1596671577
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably already have `xdg-mime` in your PATH. That's whythe reproduction steps are working even though they shouldn't.
