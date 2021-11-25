From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake8-polyfill: fix build
Date: Thu, 25 Nov 2021 15:04:30 +0000
Message-ID: <147332.c979286387@nixpkgs.nixlore.dev>
In-Reply-To: <147332@nixpkgs.nixlore.dev>
References: <147332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147332#issuecomment-979286387
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `fetchPypi` is used which doesn't fetch from upstream (or does?). So we apply upstream patch to downstream pypi source (or do I misunderstand something?). Maybe switch to upstream github source?
