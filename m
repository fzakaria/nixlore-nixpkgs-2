From: "lypanov" <lypanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tilix / aarch64
Date: Sun, 13 Sep 2020 16:39:07 +0000
Message-ID: <97905.c691694435@nixpkgs.nixlore.dev>
In-Reply-To: <97905@nixpkgs.nixlore.dev>
References: <97905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97905#issuecomment-691694435
X-GitHub-Login: lypanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldc works when disabling checks. dmd fails installation however, and it doesn't look to be a NixOS specific issue (based on a very quick look). Moving both tilix and gtkd to a direct ldc build dependency rather than dmd allowed me to build this locally on the device.
