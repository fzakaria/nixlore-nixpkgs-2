From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Sat, 04 Feb 2023 05:55:18 +0000
Message-ID: <214383.c1416671692@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416671692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`src/cryptsetup/cryptsetup.c:1327` is https://github.com/systemd/systemd-stable/blob/3402020d17ce9e75167a5415fafb54708edb1ebf/src/cryptsetup/cryptsetup.c#L1327, is our patching mangling with line numbers? A log function can't fail.
