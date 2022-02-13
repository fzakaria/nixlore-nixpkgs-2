From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.7.1 -> 9.13.0
Date: Sun, 13 Feb 2022 13:36:15 +0000
Message-ID: <159776.c1038122782@nixpkgs.nixlore.dev>
In-Reply-To: <159776@nixpkgs.nixlore.dev>
References: <159776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159776#issuecomment-1038122782
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, people with write access to GitHub repo can push commits to any open PRs (which means nixpkgs-committers can also push anything to https://github.com/johnrichardrinehart/nixpkgs/tree/postman/9.13.0 as there is opened https://github.com/NixOS/nixpkgs/pull/159842), it is as simple as `git push https://github.com/r-ryantm/nixpkgs auto-update/postman -f`

You can set whether you allow committers to push commits here: 
![](https://user-images.githubusercontent.com/20080233/153755468-3c5ec787-1247-40eb-9f56-3c40aee7477f.png)
