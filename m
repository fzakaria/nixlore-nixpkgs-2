From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 28 Aug 2021 00:51:42 +0000
Message-ID: <135477.c907540688@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-907540688
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone with commit permissions, please revert e4ade0952aed4ab76a40a4c9265d6e25e3ea93a2 and note that it broke gstreamer-bad due to the missing pkg-config .pc file. https://github.com/NixOS/nixpkgs/pull/131986#issuecomment-906676370
