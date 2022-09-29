From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] go: invoke bash directly on make.bash
Date: Thu, 29 Sep 2022 05:54:24 +0000
Message-ID: <193458.r1124663954@nixpkgs.nixlore.dev>
In-Reply-To: <193458@nixpkgs.nixlore.dev>
References: <193458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193458#pullrequestreview-1124663954
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Needs to go to staging, not master.

- Split the bash and perl changes into separate commits.

- Add a comment in each file above the bash change:
```
# invoke the bash interpreter directly on make.bash script.
# this allows using overrideAttrs with dontPatch set to true.
```
