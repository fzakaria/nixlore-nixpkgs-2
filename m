From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build elementary-files with vala 0.48
Date: Wed, 05 Aug 2020 18:29:04 +0000
Message-ID: <94711.c669370342@nixpkgs.nixlore.dev>
In-Reply-To: <94711@nixpkgs.nixlore.dev>
References: <94711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94711#issuecomment-669370342
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually need to update vala on stable in the 0.46 series which is completely fine for a stable release.
Once I've verified that works I'm going to revert the update on release-20.03 and merge the vala update to staging-20.03.
And then "revert the revert" on that branch as well.
