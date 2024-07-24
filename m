From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Wed, 24 Jul 2024 09:32:12 +0000
Message-ID: <251397.c2247363474@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-2247363474
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Arcayr,

I would like to add auto updates to Burpsuite, I have done them in a repo for ArchLinux, do you think we could scrap that and add an `updateScript` to the Burpsuite package (it's using GitHub Actions right now but I think the bot @r-ryantm would be able to do the same for Nix's side) 

Repo : https://github.com/akechishiro/aur-burpsuite
Update script : https://github.com/AkechiShiro/aur-burpsuite/blob/main/update.sh
