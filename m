From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pureref
Date: Mon, 21 Aug 2023 17:47:18 +0000
Message-ID: <250520.c1686768434@nixpkgs.nixlore.dev>
In-Reply-To: <250520@nixpkgs.nixlore.dev>
References: <250520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250520#issuecomment-1686768434
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the error message. Because the pureref website has a captcha system before downloading, it's impossible for Nix to download the .Appimage file automatically. As the error message says, go to pureref's website, download it, and then run ` nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage` to add it to the Nix store. If you then try rebuilding again, it should work without issue.
