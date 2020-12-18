From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use python3 by default
Date: Fri, 18 Dec 2020 16:57:36 +0000
Message-ID: <107119.c748203980@nixpkgs.nixlore.dev>
In-Reply-To: <107119@nixpkgs.nixlore.dev>
References: <107119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107119#issuecomment-748203980
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we somehow override texlive here and provide the new version of pygmentex?

Since it's only python script that has changes, we can just update the `texlive.bin.pygmentex` part. Please leave a TODO comment to try to revert for texlive 2021.
