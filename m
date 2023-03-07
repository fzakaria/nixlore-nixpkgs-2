From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 10:46:55 +0000
Message-ID: <219906.c1457950766@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#issuecomment-1457950766
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

besides the summary score you also get, for each unit, a detailed breakdown of options `systemd-analyze` scores and how many points it scored for. the breakdown also includes a description of what to do about each item it complains about (and not all of them need to be acted on, despite what the listing may imply). usually the options themselves are listed with suggested values to set/add, so it's mostly an exercise in checking what the service works with and adding it to the module.
