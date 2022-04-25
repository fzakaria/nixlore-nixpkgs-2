From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: vivisect not working for python3
Date: Mon, 25 Apr 2022 10:54:46 +0000
Message-ID: <138272.c1108413914@nixpkgs.nixlore.dev>
In-Reply-To: <138272@nixpkgs.nixlore.dev>
References: <138272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138272#issuecomment-1108413914
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I could just relax the cxxfilt constraint on the package and it started building again. Needs some testing still.
