From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2022.07.18 -> 2022.8.8
Date: Tue, 09 Aug 2022 03:16:14 +0000
Message-ID: <185732.c1208863935@nixpkgs.nixlore.dev>
In-Reply-To: <185732@nixpkgs.nixlore.dev>
References: <185732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185732#issuecomment-1208863935
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `2022.08.08` would be more in line with the version yt-dlp [declares itself](https://github.com/yt-dlp/yt-dlp/blob/c220d9efc892a5d94feaeb803e5f5f0a85fd2146/yt_dlp/version.py#L3); but PyPI obeys [pep-0440](https://peps.python.org/pep-0440/#final-releases) and strips the padding zeroes.

However, I'm okay with picking pypi.
