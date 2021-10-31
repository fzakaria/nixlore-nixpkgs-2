From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: Disallow output changes in installCheck
Date: Sun, 31 Oct 2021 10:23:11 +0000
Message-ID: <143862.c955673237@nixpkgs.nixlore.dev>
In-Reply-To: <143862@nixpkgs.nixlore.dev>
References: <143862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143862#issuecomment-955673237
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can chmod -w the outputs before installCheckPhase as well. What do you think ?
