From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pureref
Date: Mon, 21 Aug 2023 18:15:20 +0000
Message-ID: <250520.c1686805176@nixpkgs.nixlore.dev>
In-Reply-To: <250520@nixpkgs.nixlore.dev>
References: <250520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250520#issuecomment-1686805176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please read the error message. Because the pureref website has a captcha system before downloading, it's impossible for Nix to download the .Appimage file automatically. As the error message says, go to pureref's website, download it, and then run ` nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage` to add it to the Nix store. If you then try rebuilding again, it should work without issue.

Thank you for your prompt response. I had considered the potential solution you outlined in your reply while encountering the error. However, I had certain reservations regarding the possible negative effects on the reproducibility of the NixOS system when migrating to a new computer. Thus, I decided to add a build failure to find out if there was more to the error than I could see.
