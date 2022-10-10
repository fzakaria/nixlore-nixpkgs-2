From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikv: init at 6.3.0
Date: Mon, 10 Oct 2022 09:40:37 +0000
Message-ID: <195328.c1273049144@nixpkgs.nixlore.dev>
In-Reply-To: <195328@nixpkgs.nixlore.dev>
References: <195328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195328#issuecomment-1273049144
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not using the upstream Makefile, make sure to take great care of the feature flags: https://github.com/tikv/tikv/blob/1a9446f334c2d29417f656fa8ef4ec6a1dda95f7/Makefile#L7-L9
