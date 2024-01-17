From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 17 Jan 2024 10:53:12 +0000
Message-ID: <209941.c1895564239@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-1895564239
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting… I was also getting this error when compiling mlt alone, but I thought that it was expected since `qt` was not set, thinking that mlt was only compilable with a non-empty qt. Since kdenlive was able to compile `mlt` I thought that mlt was getting sent qt somehow. But now I'm very confused: why is `mlt` failing to build while `ffmpeg = mlt.override {ffmpeg-full}` is not?
