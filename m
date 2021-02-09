From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 09 Feb 2021 01:50:07 +0000
Message-ID: <94642.c775593828@nixpkgs.nixlore.dev>
In-Reply-To: <94642@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#issuecomment-775593828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reverted this patch in staging-next as it apparently caused the `stdenv.x86_64-darwin` build to fail.
