From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Fri, 17 Jun 2022 09:32:23 +0000
Message-ID: <177632.c1158690549@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1158690549
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the issue was DNS not working in this environment. The error wrong error message is shown (this sounds like a bug in `gopls`), and that sent on a wild goose chase.

Thanks for the assistance here, sorry for the noise!
