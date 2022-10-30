From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut: fix build
Date: Sun, 30 Oct 2022 21:46:19 +0000
Message-ID: <198586.c1296357756@nixpkgs.nixlore.dev>
In-Reply-To: <198586@nixpkgs.nixlore.dev>
References: <198586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198586#issuecomment-1296357756
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt, many thanks for that fix. I don't know the context in which this manual passing around of dependencies was introduced to begin with, but I think using `propagatedNativeBuildInputs` is cleaner. Please see https://github.com/NixOS/nixpkgs/pull/198720 for a proposal
