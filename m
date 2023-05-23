From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Tue, 23 May 2023 11:22:07 +0000
Message-ID: <154261.c1559098338@nixpkgs.nixlore.dev>
In-Reply-To: <154261@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#issuecomment-1559098338
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf Got it. Then section 17.27.2.3.4 (which I cannot link to directly) seems to apply, i.e. make it a library and use `toPythonApplication` in `all-packages.nix`.
