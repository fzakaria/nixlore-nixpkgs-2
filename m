From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 27 Mar 2023 20:04:57 +0000
Message-ID: <215905.c1485791318@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1485791318
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging PWAsForFirefox for Nix!
> 
> I just have an additional question: How are package updates supposed to be handled here? Is there some tool that can be used to automatically update the package definition and submit PR (using my GitHub Actions workflows) when I create a new version? Or are packages expected to be updated manually?

I think the idea is that Nixpkgs comes with its [auto-updater](https://ryantm.github.io/nixpkgs-update/) but here it might not work automatically because of the Cargo dependencies hash? In that case we can add a custom updater script for nixpkgs-update in this PR. After that you won't have anything to do!
