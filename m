From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Tue, 21 Mar 2023 20:11:53 +0000
Message-ID: <221845.r1351311746@nixpkgs.nixlore.dev>
In-Reply-To: <221845@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#pullrequestreview-1351311746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran CI of two of my PHP projects with this branch without issue. There might still be projects or tools that this breaks but they should probably replicate what XdebugHandler does anyway. So I propose we merge this and see if anyone complains.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
