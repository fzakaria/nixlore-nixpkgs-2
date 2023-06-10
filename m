From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: fix build issues in Darwin
Date: Sat, 10 Jun 2023 15:45:07 +0000
Message-ID: <235210.c1585710841@nixpkgs.nixlore.dev>
In-Reply-To: <235210@nixpkgs.nixlore.dev>
References: <235210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235210#issuecomment-1585710841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch to disable the tests [breaks cross-compilation](https://github.com/dgibson/dtc/pull/103#pullrequestreview-1473442177).  But also, why disable the tests instead of fixing them, or at least reporting the failure upstream?
