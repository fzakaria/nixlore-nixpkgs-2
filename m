From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.5.1 -> 1.5.2
Date: Thu, 05 Nov 2020 12:36:05 +0000
Message-ID: <102128.c722351031@nixpkgs.nixlore.dev>
In-Reply-To: <102128@nixpkgs.nixlore.dev>
References: <102128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102128#issuecomment-722351031
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update, that PR is also necessary to avoid this possible security error:
https://github.com/vmware-tanzu/velero/security/advisories/GHSA-72xg-3mcq-52v4 / https://nvd.nist.gov/vuln/detail/CVE-2020-3996
