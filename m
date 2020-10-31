From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pip: make reproducible
Date: Sat, 31 Oct 2020 13:46:52 +0000
Message-ID: <102222.c719936454@nixpkgs.nixlore.dev>
In-Reply-To: <102222@nixpkgs.nixlore.dev>
References: <102222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102222#issuecomment-719936454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest is likely due to its own cache, although that we do handle.

Please refer in the code to the upstream issue https://github.com/pypa/pip/issues/7808. Same issue was also noticed by Bazel people https://github.com/pypa/pip/issues/6505#issuecomment-659061346.
