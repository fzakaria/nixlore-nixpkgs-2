From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: netcat doesn't work on macos
Date: Fri, 05 Nov 2021 19:35:36 +0000
Message-ID: <101601.c962166478@nixpkgs.nixlore.dev>
In-Reply-To: <101601@nixpkgs.nixlore.dev>
References: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601#issuecomment-962166478
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `netcat-gnu` isn't _quite_ the same. It doesn't support e.g. SOCKS5 in the same way.
