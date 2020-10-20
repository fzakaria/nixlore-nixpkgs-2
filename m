From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aws sam cli bounds
Date: Tue, 20 Oct 2020 04:42:14 +0000
Message-ID: <101107.r512326075@nixpkgs.nixlore.dev>
In-Reply-To: <101107@nixpkgs.nixlore.dev>
References: <101107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101107#pullrequestreview-512326075
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since these are python packages, do you mind prefixing the commits with `python3Packages` so that the attr path matches?

EDIT:
for example:
```
python3Packages.aws-sam-cli: <msg>
```
