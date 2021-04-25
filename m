From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Sun, 25 Apr 2021 19:22:35 +0000
Message-ID: <116365.c826376130@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-826376130
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I would be happy to see this land soon. Sage 9.2 is broken on master and this is starting to affect other PRs (I am glad @7c6f434c pointed #120614 out, for example). https://github.com/NixOS/nixpkgs/commit/c12ef05bda5bf3d31918ee97d717cd3221926e8c would need to be reverted before landing, though (Edit: I created #120648 for that). 

@7c6f434c The only changes here since you last reviewed things are the three new Singular commits, all of them aimed at fixing aarch64 (it worked!).
