From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 21 Jul 2020 15:14:43 +0000
Message-ID: <92997.c661922579@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#issuecomment-661922579
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on our conversation on IRC:

1. You said you got the undefined symbol error resolved?

2. The compiled command line example binaries sum to under 2 megabytes and are useful for testing and troubleshooting. I think they should be unconditionally built as there's no real penalty.

3. Regarding the required Python packages, I believe you are correct, only python is required. Both setuptools and wheel can be removed. They were remnants of earlier experiments.
