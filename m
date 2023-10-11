From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVMe Issues on recent kernels.
Date: Wed, 11 Oct 2023 21:06:31 +0000
Message-ID: <257159.c1758541868@nixpkgs.nixlore.dev>
In-Reply-To: <257159@nixpkgs.nixlore.dev>
References: <257159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257159#issuecomment-1758541868
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using LUKS something that helped me reduce the frequency of errors (mitigation) was enabling triming (fstrim) in NixOS options

Also, it seems like a relative new drive but has a very high warning temperature time; errors might be thermal related.
