From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Sat, 02 Jul 2022 11:11:15 +0000
Message-ID: <179314.c1172880755@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1172880755
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir the huge number of rebuilds on darwin just for the package `curl` is because the user-accessible `curl` depends on an anonymous (?) more basic curl that is used for bootstrapping. And there are a few hundred packages between the two, so those need to be rebuilt too.
