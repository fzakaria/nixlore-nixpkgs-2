From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Mon, 06 Feb 2023 04:38:46 +0000
Message-ID: <214383.c1418507985@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1418507985
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added cat (awk actually), still on the same line:
`systemd> 1327-                                log_notice_errno(r, "TPM2 operation failed, falling back to traditional unlocking: %m");`
