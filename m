From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Chromium
Date: Fri, 29 Oct 2021 19:49:21 +0000
Message-ID: <143707.c955008557@nixpkgs.nixlore.dev>
In-Reply-To: <143707@nixpkgs.nixlore.dev>
References: <143707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143707#issuecomment-955008557
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think using `chromium:` is appropriate because this modifies multiple other packages. What is the value of splitting this in multiple commits? Keep in mind that it takes manual work and time to split commits and these vulnerabilities are being actively used in real attacks: https://docs.google.com/spreadsheets/d/1lkNJ0uQwbeC1ZTRrxdtuPLCIl7mlUreoKfSIgajnSyY/edit#gid=2129022708&range=A53:K54
