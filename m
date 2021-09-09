From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.elasticsearch: 7.13.1 -> 7.14.0
Date: Thu, 09 Sep 2021 10:29:44 +0000
Message-ID: <134623.c915964146@nixpkgs.nixlore.dev>
In-Reply-To: <134623@nixpkgs.nixlore.dev>
References: <134623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134623#issuecomment-915964146
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this update, upstream intentionally broke compatibility with the OSS version of elasticsearch: https://github.com/elastic/elasticsearch-py/issues/1639. Unless it solves any serious vulnerabilities, it's probably best to revert the update and hold off. Likely, many dependents will switch to using https://github.com/opensearch-project/opensearch-py instead, which will solve the issue.
