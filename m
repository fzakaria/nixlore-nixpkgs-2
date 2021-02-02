From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: wayland reports window protocol reports "wayland" instead of "wayland/drm"
Date: Tue, 02 Feb 2021 22:42:10 +0000
Message-ID: <111520.c772063046@nixpkgs.nixlore.dev>
In-Reply-To: <111520@nixpkgs.nixlore.dev>
References: <111520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111520#issuecomment-772063046
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@S-NA this would align with what I'm seeing. I've run Firefox several times with MOZ_LOG set and can tell that GBM/DMABUF/vaapi is all seemingly working?

I did file a bug on Firefox: https://bugzilla.mozilla.org/show_bug.cgi?id=1690164
