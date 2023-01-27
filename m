From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Fri, 27 Jan 2023 12:41:39 +0000
Message-ID: <212306.c1406457026@nixpkgs.nixlore.dev>
In-Reply-To: <212306@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#issuecomment-1406457026
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that svt-av1 is a dependency of handbrake, not ffmpeg. So setting svt-av1 to `null` would result in a failing build on aarch64. I haven't been able to figure out if there is a way to build handbrake 1.6.1 without svt-av1.
