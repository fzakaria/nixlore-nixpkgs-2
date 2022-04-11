From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-bin` build failure on x86_64-linux as of `e29253ad`
Date: Mon, 11 Apr 2022 21:32:25 +0000
Message-ID: <167442.c1095587721@nixpkgs.nixlore.dev>
In-Reply-To: <167442@nixpkgs.nixlore.dev>
References: <167442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167442#issuecomment-1095587721
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't hear back from upstream TF, I propose that we just drop Darwin support for the time being. Users can always use the default source build which does have Darwin support anyways.
