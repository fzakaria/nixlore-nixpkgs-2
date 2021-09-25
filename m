From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Sat, 25 Sep 2021 14:47:34 +0000
Message-ID: <114419.c927131563@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-927131563
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tightened the permissions for appservices by assigning a different user and group for each and then adding synapse to the groups: https://github.com/Flakebi/nixpkgs/commit/ca5321dfc8c892f999e623329136ee1b71d62d74
Feel free to incorporate that.
