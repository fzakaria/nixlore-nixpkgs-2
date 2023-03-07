From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 02:23:05 +0000
Message-ID: <219104.c1457401276@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1457401276
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run a test on a old x86_64-linux machine (i5-4250U) without nvidia card, torch and torch-bin show consistent similar results (49.641s vs 48.227s).

On aarch64-darwin, the different is significant (86.738s vs 8.796s).

Can someone run the test on x86_64-darwin?
