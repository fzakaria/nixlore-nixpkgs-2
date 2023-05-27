From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuit-pro: init at 2022.3.4
Date: Sat, 27 May 2023 13:36:38 +0000
Message-ID: <168491.r1447383678@nixpkgs.nixlore.dev>
In-Reply-To: <168491@nixpkgs.nixlore.dev>
References: <168491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168491#pullrequestreview-1447383678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The free version uses `buildFHSEnv`. I'm surprised you didn't use it here as well. If such a difference was to exist, I'd expect the free version to not require `buildFHSEnv`, and not vice versa.
