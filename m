From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 04 Jul 2022 12:50:21 +0000
Message-ID: <179159.c1173783665@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1173783665
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes of course. Though I think I would've preferred if an aarch64-darwin-only `optionals` flag made it to master first and staging then had a change to remove it for all platforms. All dependent programs (which are a *ton*) will now remain broken on aarch64-darwin for at least a few weeks which isn't great.
