From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Mon, 19 Sep 2022 17:22:21 +0000
Message-ID: <140890.c1251318415@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-1251318415
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin @Majiir I added an (optional) option `dynamicEndpointRefreshRestartSeconds` to set the retry delay directly. 
If the option is not set, the value `dynamicEndpointRefreshSeconds` will be used, so the default behaviour is unchanged vs the previous version of this PR.
