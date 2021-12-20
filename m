From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 20 Dec 2021 11:47:00 +0000
Message-ID: <137939.c997852720@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-997852720
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be easier if the PR wouldn't contain so much unrelated formatting.

I have cleaned up the PR and updated the packages to 4.4.10 and 5.0.3 respectively. Theoretically the changes would also work for mongodb 5.0.5, but only on linux. On darwin the installation errors out due to nixpkgs still using the 10.12 SDK, but at least 10.13 is required starting with 5.0.4.
