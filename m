From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 2 - 2021-11-16
Date: Fri, 19 Nov 2021 03:57:44 +0000
Message-ID: <146259.c973711645@nixpkgs.nixlore.dev>
In-Reply-To: <146259@nixpkgs.nixlore.dev>
References: <146259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146259#issuecomment-973711645
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it was a race condition when doing a home-manager switch with several concurrent builders. Building it directly went ok and completed succesfully.
