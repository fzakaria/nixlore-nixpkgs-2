From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: 2.0 -> 2.1
Date: Fri, 27 Jan 2023 23:26:39 +0000
Message-ID: <213026.c1407187935@nixpkgs.nixlore.dev>
In-Reply-To: <213026@nixpkgs.nixlore.dev>
References: <213026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213026#issuecomment-1407187935
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a fix for the DXVK 1.10.3 build. The script modification is only needed for DXVK 2.1. ~~Unfortunately, it looks like there is a problem with the MingwW64 cross compiler now on Darwin.~~

Update: The failure was due to sandboxing blocking something needed by GCC. That’s … odd.
