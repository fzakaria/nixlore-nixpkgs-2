From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: DLNA/uPnP client doesn't work or detect anything
Date: Wed, 03 Apr 2024 17:31:11 +0000
Message-ID: <211419.c2035187686@nixpkgs.nixlore.dev>
In-Reply-To: <211419@nixpkgs.nixlore.dev>
References: <211419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211419#issuecomment-2035187686
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upstream issue (https://code.videolan.org/videolan/vlc/-/issues/24992) mentions that VLC selects *one* network interface for the service discovery, and that if the system has multiple interfaces it might not work.
