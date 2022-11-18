From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zlint: init at 3.4.0
Date: Fri, 18 Nov 2022 16:52:33 +0000
Message-ID: <201537.c1320278343@nixpkgs.nixlore.dev>
In-Reply-To: <201537@nixpkgs.nixlore.dev>
References: <201537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201537#issuecomment-1320278343
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi the hash mismatch is inconsistent.
I got `fetchFromGitHub` to generate both. I believe the `leaveDotGit` renders the derivation non-reproducible.
