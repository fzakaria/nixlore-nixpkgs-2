From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.datadog: fix tests
Date: Wed, 10 Mar 2021 12:30:04 +0000
Message-ID: <114907.c795346955@nixpkgs.nixlore.dev>
In-Reply-To: <114907@nixpkgs.nixlore.dev>
References: <114907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114907#issuecomment-795346955
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixops`, not sure why this wasn't caught at the time. See #115760.
