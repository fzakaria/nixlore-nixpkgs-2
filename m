From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sun, 10 Apr 2022 15:46:35 +0000
Message-ID: <167993.c1094300347@nixpkgs.nixlore.dev>
In-Reply-To: <167993@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#issuecomment-1094300347
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff quite clearly affects only the pycurl package or anything that depends on it.  And on Hydra that package [fails](https://hydra.nixos.org/eval/1754566?filter=pycurl).  So if I didn't overlook anything, it should only rebuild those (transitive) failures.
