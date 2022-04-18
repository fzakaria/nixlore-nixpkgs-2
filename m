From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 18 Apr 2022 23:30:33 +0000
Message-ID: <141883.c1101853616@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101853616
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> im curious how [8b2eed2](https://github.com/NixOS/nixpkgs/commit/8b2eed21b7ecdb8f788810f21ea927c0cabea8c5) works ...
 
Me myself don't know how either, I removed that line simply because it was patching too much, breaking unrelated cmake files specifically the one for libdrm vendoered in qtbase. And somehow, it just works.
