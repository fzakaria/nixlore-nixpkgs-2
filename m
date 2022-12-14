From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.4.5.s6
Date: Wed, 14 Dec 2022 16:50:36 +0000
Message-ID: <205978.c1351760171@nixpkgs.nixlore.dev>
In-Reply-To: <205978@nixpkgs.nixlore.dev>
References: <205978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205978#issuecomment-1351760171
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the npm package `ffmpeg-static` tries to download binaries during installation, breaking the build when sandboxed. This is still WIP while I figure that out.
