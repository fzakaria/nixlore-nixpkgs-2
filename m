From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 01 Oct 2021 19:40:14 +0000
Message-ID: <139354.c932502327@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-932502327
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note, @tcbravo, I think nvidia ships their own embedded egl-wayland, which is what the installed egl_externalplatform json ends up pointing to. If you end up wanting to use that newer egl-wayland, you may want to infact override this /etc/egl... symlink so that it instead causes the updated egl-wayland to be loaded. (As noted in the other Issue, there are *some* differences between the two already, even without the version bump)
