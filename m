From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Sat, 20 Mar 2021 01:02:40 +0000
Message-ID: <116717.c803212818@nixpkgs.nixlore.dev>
In-Reply-To: <116717@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#issuecomment-803212818
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should not carry insecure, unsupported JDK versions in a rolling-release distro like NixOS / nixpkgs; we should carry the current LTS release and the current release, nothing more.  If users need an intermediate release like 15, they should pin nixpkgs at an older revisions where it was present.
