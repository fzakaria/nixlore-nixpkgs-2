From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sat, 20 Feb 2021 02:08:39 +0000
Message-ID: <110784.c782522935@nixpkgs.nixlore.dev>
In-Reply-To: <110784@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#issuecomment-782522935
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Well, the script is so simple that the mock server would likely be more complex and prone to breakage, tbh. Since we're aiming for `afterburn` to replace the authorized keys fetching (almost the entire script) anyways, we should probably focus on writing tests for it instead of wasting our effort on this stop-gap solution.
