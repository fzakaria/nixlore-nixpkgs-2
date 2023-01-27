From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 27 Jan 2023 10:02:24 +0000
Message-ID: <212930.c1406279228@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1406279228
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rqbit` was another interesting rust based program I considered for this PR, but it doesn't support exiting after download, and I couldn't figure out a way to do it https://github.com/ikatson/rqbit/issues/14

Maybe we could make a minimal transmission-cli derivation for the purposes of this FOD fetcher?
