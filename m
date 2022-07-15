From: "shadaj" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix broken TPM support
Date: Fri, 15 Jul 2022 16:30:31 +0000
Message-ID: <181498.c1185705692@nixpkgs.nixlore.dev>
In-Reply-To: <181498@nixpkgs.nixlore.dev>
References: <181498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181498#issuecomment-1185705692
X-GitHub-Login: shadaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting, perhaps there are multiple issues. For me Windows guests with BitLocker enabled would hang because they would fail to load keys from the TPM, so this fixed hangs for me. FWIW, I also am passing through VFIO devices...
