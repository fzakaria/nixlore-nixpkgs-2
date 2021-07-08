From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix incorrect segment length in hls
Date: Thu, 08 Jul 2021 07:10:39 +0000
Message-ID: <129317.c876190675@nixpkgs.nixlore.dev>
In-Reply-To: <129317@nixpkgs.nixlore.dev>
References: <129317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129317#issuecomment-876190675
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it might've been an easier solution to just override the package used by peertube to contain the patch but since this is an issue you might run into when using it normally too, it's probably better to just patch it globally.
