From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: init at 1.16.0
Date: Tue, 26 Jan 2021 08:50:05 +0000
Message-ID: <110753.c767395884@nixpkgs.nixlore.dev>
In-Reply-To: <110753@nixpkgs.nixlore.dev>
References: <110753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110753#issuecomment-767395884
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at the python package: it uses `fetchpypi` to get the sources and simply switching the sources to the plain GithHub sources failed and would require more work. I would suggest to keep the plain C-version and python version separate for now.
