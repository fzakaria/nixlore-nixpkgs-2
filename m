From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Mon, 03 Apr 2023 18:17:30 +0000
Message-ID: <224451.c1494770891@nixpkgs.nixlore.dev>
In-Reply-To: <224451@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#issuecomment-1494770891
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think switching to the official CRAN mirror makes the most sense, but can we add some logic to reproduce historical dates?

Maybe this is also a good time to work on configurable mirrors, so someone can select the nearest mirror (which might be private).
