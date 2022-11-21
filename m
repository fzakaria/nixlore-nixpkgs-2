From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ninja fails to cross compile for aarch64 due to exec format error
Date: Mon, 21 Nov 2022 08:52:31 +0000
Message-ID: <202111.c1321711658@nixpkgs.nixlore.dev>
In-Reply-To: <202111@nixpkgs.nixlore.dev>
References: <202111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202111#issuecomment-1321711658
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not seem to support cross bootstrap for now, but I've authored an experimental patch for that: https://github.com/NickCao/ninja/commit/92330cc2320cc8aac432d80da12235abcb2bb449
