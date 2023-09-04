From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dependencies are no longer checked
Date: Mon, 04 Sep 2023 12:48:59 +0000
Message-ID: <253131.c1705216903@nixpkgs.nixlore.dev>
In-Reply-To: <253131@nixpkgs.nixlore.dev>
References: <253131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253131#issuecomment-1705216903
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be a good thing? Since long ago it's been a problem that you need runtime dependencies when building a python package in nixpkgs. You should only need buildtime dependencies, and runtime ones for installing it (not building it). See the whole story in https://github.com/NixOS/nixpkgs/issues/170577 and https://github.com/NixOS/nixpkgs/issues/26400.
