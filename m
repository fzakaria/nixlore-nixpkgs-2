From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sygnal
Date: Fri, 10 Sep 2021 20:22:09 +0000
Message-ID: <137092.c917188226@nixpkgs.nixlore.dev>
In-Reply-To: <137092@nixpkgs.nixlore.dev>
References: <137092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137092#issuecomment-917188226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a cursory look we are missing the following dependencies:
- "aioapns>=1.10",
- "jaeger-client>=4.0.0",

Testing happens using twisted trial: https://github.com/matrix-org/sygnal/blob/d8ba80e8be6d161c505feb9b378ec16ca63e4dbf/.github/workflows/pipeline.yml#L38

Does not look too difficult, but I wouldn't want to maintain anything I don't use myself.
