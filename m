From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.google-cloud-testutils` build failure on x86_64-linux as of `2a49ffd1`
Date: Fri, 19 May 2023 01:07:18 +0000
Message-ID: <232719.c1553869670@nixpkgs.nixlore.dev>
In-Reply-To: <232719@nixpkgs.nixlore.dev>
References: <232719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232719#issuecomment-1553869670
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not quite sure if urllib3 should be added to `propagatedBuildInputs` on `google-auth` or on `google-cloud-testutils `
