From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools is broken (again)
Date: Sat, 20 Nov 2021 19:02:23 +0000
Message-ID: <146659.c974696488@nixpkgs.nixlore.dev>
In-Reply-To: <146659@nixpkgs.nixlore.dev>
References: <146659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146659#issuecomment-974696488
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That seems to work. Will you make a PR? Suggestion: change `cd tools; ...` to `cd tools && ...` to fail as early as possible if "tools" is missing.
