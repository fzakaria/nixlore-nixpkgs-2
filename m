From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide fails to build on `aarch64-darwin`
Date: Mon, 15 Nov 2021 00:21:10 +0000
Message-ID: <145523.c968399876@nixpkgs.nixlore.dev>
In-Reply-To: <145523@nixpkgs.nixlore.dev>
References: <145523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145523#issuecomment-968399876
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is quite strange about this package, I've been trying to fix the build, but it has a lot of non deterministic failures. Sometimes it can't find this or that header which I've verified existed when the build started, sometimes it can't find some object output. It's like something is deleting the files while the build is running. I have not had this with other packages, and I'm having these same issues on both my Intel and M1 machines.
