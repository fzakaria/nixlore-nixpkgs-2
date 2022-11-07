From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Mon, 07 Nov 2022 02:28:13 +0000
Message-ID: <199231.c1305002533@nixpkgs.nixlore.dev>
In-Reply-To: <199231@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#issuecomment-1305002533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure what's the proper way to provide the optional dependency of ffmpeg. go2tv just runs the executable if it's available, to do transcoding.

If we don't want to add it to a wrapper all the time there is none. Optional wrappers just to populate PATH are overkill.
