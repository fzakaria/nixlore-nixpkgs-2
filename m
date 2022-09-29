From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] schildichat-{web,desktop}: 1.10.12-sc.1 -> 1.11.8-sc.1
Date: Thu, 29 Sep 2022 06:55:32 +0000
Message-ID: <193442.c1261847183@nixpkgs.nixlore.dev>
In-Reply-To: <193442@nixpkgs.nixlore.dev>
References: <193442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193442#issuecomment-1261847183
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the electron 20 packaging should be backported too then. An element / schildichat desktop release includes a specific electron version that the upstream binaries are built against, and we should at least match the major version.

https://github.com/SchildiChat/element-desktop/blob/0be4f8fcb49e4c0c66f3b63c69cb91711092f461/package.json#L72
