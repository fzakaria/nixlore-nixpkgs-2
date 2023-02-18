From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmission: patch to load legacy openssl provider
Date: Sat, 18 Feb 2023 15:22:59 +0000
Message-ID: <216953.c1435699185@nixpkgs.nixlore.dev>
In-Reply-To: <216953@nixpkgs.nixlore.dev>
References: <216953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216953#issuecomment-1435699185
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth that does sound quite likely, yes. Packages propagating `openssl` or `curl` (which propagates `openssl`) often lead to all kinds of _interesting_ problems.
