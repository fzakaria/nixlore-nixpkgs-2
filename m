From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Wed, 28 Jun 2023 13:10:59 +0000
Message-ID: <234754.c1611387839@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1611387839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to fail most of the time, with a timeout in OpenEXR.IlmImf.  When the package does successfully build for me, it still takes a long time, so maybe the timeout for that test just needs to be increased?
