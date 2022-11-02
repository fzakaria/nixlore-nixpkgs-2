From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Wed, 02 Nov 2022 22:44:29 +0000
Message-ID: <199231.c1301460651@nixpkgs.nixlore.dev>
In-Reply-To: <199231@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#issuecomment-1301460651
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to create 2 separate packages, one just cli (go2tv-lite), the other a gui version (based on go-gl/glfw).


I'm still not sure what's the proper way to provide the optional dependency of ffmpeg. go2tv just runs the executable if it's available, to do transcoding.
