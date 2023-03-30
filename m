From: "Dulanjala007" <Dulanjala007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Thu, 30 Mar 2023 14:48:46 +0000
Message-ID: <218859.c1490440483@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1490440483
X-GitHub-Login: Dulanjala007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have the same issue...
workaround for now: LD_LIBRARY_PATH=/run/opengl-driver/lib/ mpv  video.mkv
