From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 14.5.0 -> 14.5.2
Date: Sat, 11 Dec 2021 22:06:29 +0000
Message-ID: <150201.c991795474@nixpkgs.nixlore.dev>
In-Reply-To: <150201@nixpkgs.nixlore.dev>
References: <150201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150201#issuecomment-991795474
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlouzan Yes it is ready, and it fixes  CVE-2021-39939.

But it **doesn't** fix CVE-2021-39947, that will only be done once https://github.com/NixOS/nixpkgs/pull/149871 (fixing CVE-2021-44717) is hits master.

See https://about.gitlab.com/releases/2021/12/10/security-release-gitlab-runner-14-5-2-released/ for details on the differend CVEs.
