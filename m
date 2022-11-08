From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Tue, 08 Nov 2022 13:05:18 +0000
Message-ID: <199504.c1307185412@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1307185412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, last comment... I promise :smile:

`description` values in `mkOption` should always end in a period... and if you're changing that you might want to mention about the automatic conflict resolution. Just something simple like "in case of conflict the higher value will be taken" or whatever.
