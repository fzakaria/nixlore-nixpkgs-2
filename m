From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Wed, 05 May 2021 10:23:13 +0000
Message-ID: <121706.r652143174@nixpkgs.nixlore.dev>
In-Reply-To: <121706@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#pullrequestreview-652143174
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! If it's easy to run the tests that don't need network or docker you might be able to do it in custom checkPhase, though you can see that `doChecks = false;` is used quite often in similar cases.

Reviewed-by: mmilata <mmilata@users.noreply.github.com>
