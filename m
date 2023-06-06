From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lagrange: 1.16.2 -> 1.16.3"
Date: Tue, 06 Jun 2023 17:49:42 +0000
Message-ID: <236316.c1579207749@nixpkgs.nixlore.dev>
In-Reply-To: <236316@nixpkgs.nixlore.dev>
References: <236316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236316#issuecomment-1579207749
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this error by adding `float documentFontSizeFactor` to the type signatures, but I still run into linking errors if I skip the warning
