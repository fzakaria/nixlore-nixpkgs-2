From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] python3Packages.twisted: Resolve host header injection vulnerability
Date: Tue, 15 Nov 2022 00:19:04 +0000
Message-ID: <201257.c1314582822@nixpkgs.nixlore.dev>
In-Reply-To: <201257@nixpkgs.nixlore.dev>
References: <201257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201257#issuecomment-1314582822
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can rely on the `checkPhase`s of depending packages - e.g. those listed in `passthru.tests` in unstable (added around #168407)
