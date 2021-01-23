From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 17:07:28 +0000
Message-ID: <110595.c766142287@nixpkgs.nixlore.dev>
In-Reply-To: <110595@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#issuecomment-766142287
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested voice calling and it worked great.
Video support doesn't work because gst-plugins-good doesn't support qtqml, I added a PR #110608 to fix that.
