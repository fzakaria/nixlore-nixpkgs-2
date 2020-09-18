From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Fri, 18 Sep 2020 12:17:56 +0000
Message-ID: <98214.c694834201@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-694834201
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer that I am not sure about this but this is what I believe happens:

- When you submit the PR, by default ofBorg just checks that the nix evaluates (i.e. doesn't build anything)
- If the user is recognised(?) by ofBorg (via putting in a pr to ofBorg) and the pr title has a certain format, or if someone types ofBorg build (but actually tagging ofBorg), it tries to build the package and runs any tests contained in `passthru.tests`

However the CI checks have looked a bit different recently, and I'm not sure if there is a detailed description of what they do somewhere
