From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-camo: init at 2.4.0
Date: Wed, 25 May 2022 17:02:34 +0000
Message-ID: <172447.c1137562253@nixpkgs.nixlore.dev>
In-Reply-To: <172447@nixpkgs.nixlore.dev>
References: <172447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172447#issuecomment-1137562253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't close enough attention when merging and there are some tests which try to access the internet which does not work in the sandbox. Going to fix that in a PR.
