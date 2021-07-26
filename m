From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine-oslogin: 20210429.00 -> 20210707.00
Date: Mon, 26 Jul 2021 07:45:31 +0000
Message-ID: <131374.r714538839@nixpkgs.nixlore.dev>
In-Reply-To: <131374@nixpkgs.nixlore.dev>
References: <131374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131374#pullrequestreview-714538839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs a change in the tests, as upstream switched from `metadata.google.internal` to the bare IP - and the test uses /etc/host to rewrite requests there:

https://github.com/GoogleCloudPlatform/guest-oslogin/compare/20210429.00...20210707.00#diff-e268c5101f100876fac7ea03e057be16844eb539459e64ba22879f9591390f9aR53
