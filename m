From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: refactor version generation
Date: Wed, 24 Aug 2022 13:19:45 +0000
Message-ID: <179372.c1225716913@nixpkgs.nixlore.dev>
In-Reply-To: <179372@nixpkgs.nixlore.dev>
References: <179372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179372#issuecomment-1225716913
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies, it appears I missed this before. This definitely looks interesting, id be interested in trying to get something similar merged that doesn't use `lib.importJson`. That uses IFD, which is prohibited in nixpkgs.


If you're still interested in this, all that would need to happen is for the python script to produce nix code instead of json.
