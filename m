From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: add GCS feature flag
Date: Sun, 07 Nov 2021 15:22:33 +0000
Message-ID: <144610.c962629818@nixpkgs.nixlore.dev>
In-Reply-To: <144610@nixpkgs.nixlore.dev>
References: <144610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144610#issuecomment-962629818
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's fun. It looks like we're hitting this https://github.com/boostorg/process/issues/55. In theory this should build if we use `boost170` on darwin. I'll add an assert so that people are aware of the need to upgrade to boost170 on darwin when s3 is enabled :grimacing:
