From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 13.12.4 -> 14.0.1
Date: Wed, 23 Jun 2021 09:18:53 +0000
Message-ID: <127824.c866674993@nixpkgs.nixlore.dev>
In-Reply-To: <127824@nixpkgs.nixlore.dev>
References: <127824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127824#issuecomment-866674993
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ofborg aarch64 job ran into a timeout, but it works fine locally ✅

It should be noted that this requires upgrading Postgres to >=12, which was not the default in 21.05. I still think it should be backported, since we will not be able to provide security fixes for GitLab 13.x until the end of the 21.05 release cycle.
