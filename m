From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Tue, 18 Aug 2020 09:10:02 +0000
Message-ID: <95671.c675360535@nixpkgs.nixlore.dev>
In-Reply-To: <95671@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#issuecomment-675360535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way this is bug in some other component, maybe we should do the same `dh_strip` does:

> * dh_strip: Skip stripping of guile-2.2 files by skipping all all files matching "/guile/.*\.go$".  Thanks to Jeremy Bicha and Rob Browning.  (Closes: #907061)
