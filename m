From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: support cross compile
Date: Thu, 05 May 2022 15:14:37 +0000
Message-ID: <171672.c1118680348@nixpkgs.nixlore.dev>
In-Reply-To: <171672@nixpkgs.nixlore.dev>
References: <171672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171672#issuecomment-1118680348
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have only tested this answer for x86_64-linux and aarch64-linux. So there's the possibility that we could explicitly fail the build if we are doing cross compilation for any other hostPlatform.
