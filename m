From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow v2 fails to build
Date: Tue, 22 Sep 2020 16:34:01 +0000
Message-ID: <90025.c696837063@nixpkgs.nixlore.dev>
In-Reply-To: <90025@nixpkgs.nixlore.dev>
References: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025#issuecomment-696837063
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a big issue.

What you're recommending would fix the build, but could subtlety break other packages at runtime.

Python packaging is a mess.
