From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.11.1 -> 3.0.12
Date: Sat, 23 Jan 2021 22:22:27 +0000
Message-ID: <110379.c766188934@nixpkgs.nixlore.dev>
In-Reply-To: <110379@nixpkgs.nixlore.dev>
References: <110379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110379#issuecomment-766188934
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I removed the offending substituteInPlace. I presume obs-ndi did not build for you because a dependency is unfree and/or requires a manual download of sources?
