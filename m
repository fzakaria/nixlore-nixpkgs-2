From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Tue, 23 May 2023 14:44:47 +0000
Message-ID: <229210.c1559573832@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1559573832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking out loud a bit. I think this should be a follow up PR, but I’d also like to see the 10.{12, 13, 14, 15} SDKs added to this, and the source-based SDK defined as an overlay over the upstream frameworks.

Do we really need those? This PR already adds 50k lines of vendored json and so far we lived a long time without every minor version.
