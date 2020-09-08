From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 87: ubridge-0.9.18: 1 advisory [5.5]
Date: Tue, 08 Sep 2020 10:48:20 +0000
Message-ID: <92066.c688786885@nixpkgs.nixlore.dev>
In-Reply-To: <92066@nixpkgs.nixlore.dev>
References: <92066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92066#issuecomment-688786885
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot to close this. The [fix](https://github.com/GNS3/ubridge/commit/2eb0d1dab6a6de76cf3556130a2d52af101077db) is already in 0.9.18 so the CVE references the wrong version. It also wouldn't affect us anyway as we don't set the SUID bit.
