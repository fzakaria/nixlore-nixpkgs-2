From: "Noir-" <Noir-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Sun, 30 Aug 2020 19:31:53 +0000
Message-ID: <96321.c683460731@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-683460731
X-GitHub-Login: Noir-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried the quick and dirty way: I installed ffmpeg-full from the unstable channel and configured Jellyfin to use it. This fixed all the problems for me. I somehow assumed that the dependencies of unstable packages will be installed from the unstable channel as well. But obviously I was wrong?
