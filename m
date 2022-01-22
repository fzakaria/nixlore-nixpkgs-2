From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto Fonts CJK fails to build
Date: Sat, 22 Jan 2022 19:24:55 +0000
Message-ID: <156180.c1019343256@nixpkgs.nixlore.dev>
In-Reply-To: <156180@nixpkgs.nixlore.dev>
References: <156180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156180#issuecomment-1019343256
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine I too believe you're having problems with the download. The size of download indicated by your initial log output is 413MB, while in the next screenshot, it goes down to 274MB. Both are far too small considering that the total size of the unpacked archive is around 4GB. For reference, [Hydra downloaded around 2.9GB](https://hydra.nixos.org/build/165169526/nixlog/1).
