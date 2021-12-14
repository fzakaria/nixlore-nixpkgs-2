From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox high memory usage
Date: Tue, 14 Dec 2021 17:59:38 +0000
Message-ID: <150674.c993836678@nixpkgs.nixlore.dev>
In-Reply-To: <150674@nixpkgs.nixlore.dev>
References: <150674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150674#issuecomment-993836678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this. I assume this is related to our source builds having disabled jemalloc quite recently. I submitted a PR to rectify that. PTAL.
