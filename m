From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.virtualenv: don't add fish as a checkInput
Date: Tue, 02 Mar 2021 08:30:54 +0000
Message-ID: <114809.c788724415@nixpkgs.nixlore.dev>
In-Reply-To: <114809@nixpkgs.nixlore.dev>
References: <114809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114809#issuecomment-788724415
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some weird reason, this breaks python2Packages.virtualenv.

These two failing tests should be disabled. They check whether `python3` can be found. This will fail with Python 2 but also PyPy or any other Python interpreter.
