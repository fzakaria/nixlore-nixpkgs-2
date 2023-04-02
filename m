From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: fix slic3r for non-gnome users
Date: Sun, 02 Apr 2023 09:08:49 +0000
Message-ID: <224331.c1493273626@nixpkgs.nixlore.dev>
In-Reply-To: <224331@nixpkgs.nixlore.dev>
References: <224331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224331#issuecomment-1493273626
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![works badge](https://cdn.jsdelivr.net/gh/nikku/works-on-my-machine@v0.2.0/badge.svg)


Before this PR: There are a lot of `Pango-CRITICAL **: 17:06:30.828: pango_font_description_set_size: assertion 'size >= 0' failed` logs. Trying to open a file crashes it immediately `Lib-GIO-ERROR **: 17:07:13.509: No GSettings schemas are installed on the system`.

After this PR: No any error logs, and open a file does not crash it.
