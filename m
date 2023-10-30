From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Mon, 30 Oct 2023 09:13:26 +0000
Message-ID: <242359.c1784773756@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1784773756
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ffmpeg part of this is probably rather trivial. As long as it builds and still works for everything else, I don't see why we shouldn't add this to at least ffmpeg-full. Once it's been enabled there for a release, we can move it to regular ffmpeg should some other package (jellyfin?) require it. Closure size might be a concern at that point, have you tested that?
