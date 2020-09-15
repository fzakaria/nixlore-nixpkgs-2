From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: Remove version 0.7 and 1.1
Date: Tue, 15 Sep 2020 05:07:05 +0000
Message-ID: <93333.c692467004@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333#issuecomment-692467004
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builds are broken

IIRC *all* `julia` builds are broken, due to failing tests. Would it make sense to `doCheck = false` to all of them?
