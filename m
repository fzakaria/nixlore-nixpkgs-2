From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawing: fix build with meson 0.61
Date: Thu, 07 Apr 2022 09:28:31 +0000
Message-ID: <167664.c1091422115@nixpkgs.nixlore.dev>
In-Reply-To: <167664@nixpkgs.nixlore.dev>
References: <167664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167664#issuecomment-1091422115
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also adding the fix for data/meson.build because it is required to build with `-Denable-translations-and-appdata=false`.
