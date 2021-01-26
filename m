From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.avion: init at 0.10
Date: Tue, 26 Jan 2021 13:59:52 +0000
Message-ID: <110399.c767559155@nixpkgs.nixlore.dev>
In-Reply-To: <110399@nixpkgs.nixlore.dev>
References: <110399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110399#issuecomment-767559155
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bluepy` is linux-only. Looks like that I have to mark the packages which depends on it with `platforms = platforms.linux;` as well.
