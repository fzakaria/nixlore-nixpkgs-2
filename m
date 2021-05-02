From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 16:51:06 +0000
Message-ID: <121425.c830837911@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-830837911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another potential issue is that pypi has been known to remove versions of package to prevent "future installations" from receiving a bad release. Good in intention, but would break reproducibility for us as well.
