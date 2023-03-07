From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidiaPackages.legacy_470
Date: Tue, 07 Mar 2023 01:12:02 +0000
Message-ID: <219907.c1457314426@nixpkgs.nixlore.dev>
In-Reply-To: <219907@nixpkgs.nixlore.dev>
References: <219907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219907#issuecomment-1457314426
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the patch other distros are using:
https://gist.github.com/joanbm/963906fc6772d8955faf1b9cc46c6b04

Bonus patch for 6.3 if Nvidia doesn't release a maintenance update:
https://gist.github.com/joanbm/d10e9cbbbb8e245b6e7e27b2db338faf
