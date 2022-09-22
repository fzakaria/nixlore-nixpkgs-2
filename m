From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: add comment explaining allowSubstitutes=false
Date: Thu, 22 Sep 2022 15:45:02 +0000
Message-ID: <192205.c1255216912@nixpkgs.nixlore.dev>
In-Reply-To: <192205@nixpkgs.nixlore.dev>
References: <192205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192205#issuecomment-1255216912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is only a small 108M and the final build 251M which should not make any difference for hydra or the CDN. Also this is a recuring problem, so I firmly believe we try to save bandwidth at the wrong point here. Closing and removing that from meta in my PR.
