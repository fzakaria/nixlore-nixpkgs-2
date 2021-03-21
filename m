From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.0.11-3 -> 7.0.11-4
Date: Sun, 21 Mar 2021 12:40:10 +0000
Message-ID: <117114.c803571515@nixpkgs.nixlore.dev>
In-Reply-To: <117114@nixpkgs.nixlore.dev>
References: <117114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117114#issuecomment-803571515
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I figured that imagemagick receives so many security updates that we may want to keep it up to date on the stable release anyway. At least for minor version bumps like 7.0.11 -> 7.0.12.
Also upstream has the bad habit of not mentioning closed CVEs in the changelog (nor the commit messages), so imho it is too error prone to determine wether a release is security relevant or not.
