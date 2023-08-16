From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Wed, 16 Aug 2023 00:19:49 +0000
Message-ID: <169447.c1679792148@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1679792148
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't really see the point in setting a custom HBINPATH now. It's coded in that you can't just have the executables in the path. You'd have to change stuff all over the code to make it work without that assembly of executables in /lib/peazip/res/bin.
