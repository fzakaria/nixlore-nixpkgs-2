From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: downgrade qt to 5.12
Date: Mon, 10 May 2021 14:31:57 +0000
Message-ID: <122211.c836773256@nixpkgs.nixlore.dev>
In-Reply-To: <122211@nixpkgs.nixlore.dev>
References: <122211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122211#issuecomment-836773256
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.7.x is for test builds. Should we maintain both versions, newer only or stable only?

> Currently, we have two different versions: stable and test builds. I propose to change the schema. Each version with even number like 0.6.0, 0.8.0, 1.0.0 and so on will be stable release. Each with odd number 0.7.0, 0.9.0, 1.1.0 will be a version for testing. Instead of publishing a test build each time we will publish a new release for the test version. At the end of the test cycle, a new stable version will be released. For example, 0.7.0 will be published as 0.8.0. Testing will be continued in 0.9.0.

https://gitlab.com/smart-pattern/valentina/-/issues/5
