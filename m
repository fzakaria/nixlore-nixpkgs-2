From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper: remove redundant arg
Date: Thu, 03 Dec 2020 22:26:49 +0000
Message-ID: <103053.c738375666@nixpkgs.nixlore.dev>
In-Reply-To: <103053@nixpkgs.nixlore.dev>
References: <103053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103053#issuecomment-738375666
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified reverting this fixes both bazel and libmodplug, which are currently broken on master. It's possible other packages are affected too.
