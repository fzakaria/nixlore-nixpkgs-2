From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The gdb package on darwin contains no binaries
Date: Tue, 30 Nov 2021 16:58:24 +0000
Message-ID: <147953.c982829719@nixpkgs.nixlore.dev>
In-Reply-To: <147953@nixpkgs.nixlore.dev>
References: <147953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147953#issuecomment-982829719
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to add `isl` such that it is detected by the configure script but it still claims that `gdb` is not supported. Apparently that was not the reason.
