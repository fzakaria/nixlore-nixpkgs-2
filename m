From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many projects using `fetchFromGitHub` `src.rev` as a commit hash when it's now just the version
Date: Tue, 07 Mar 2023 21:57:25 +0000
Message-ID: <106543.c1458929062@nixpkgs.nixlore.dev>
In-Reply-To: <106543@nixpkgs.nixlore.dev>
References: <106543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106543#issuecomment-1458929062
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you replaced Rev did you also update/invalidate the sha256/hash?
If you leave the hash it will just hit the existing match whether or not the Rev had changed
