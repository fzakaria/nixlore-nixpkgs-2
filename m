From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: take fetchcvs from buildPackages to fix eval
Date: Wed, 14 Apr 2021 15:36:06 +0000
Message-ID: <119430.c819613958@nixpkgs.nixlore.dev>
In-Reply-To: <119430@nixpkgs.nixlore.dev>
References: <119430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119430#issuecomment-819613958
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I couldn't pin point *exactly* what was causing this behavior, but I figured at some point something would probably choose incorrectly between `nativeDrv` and `crossDrv` or something along those lines. Unfortunately these sorts of things don't really give a helpful trace.
