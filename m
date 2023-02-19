From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.networkmanager: fix build
Date: Sun, 19 Feb 2023 11:49:56 +0000
Message-ID: <217023.c1435967032@nixpkgs.nixlore.dev>
In-Reply-To: <217023@nixpkgs.nixlore.dev>
References: <217023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217023#issuecomment-1435967032
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting the fix in the ppp package is turning out to be difficult, because there have been so many changes in the ppp project since the last release.

I suggest we go back to the shim header for now, but add a comment that this workaround can be removed after ppp 2.5.0.
