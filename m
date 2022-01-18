From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 18:24:49 +0000
Message-ID: <140147.c1015691133@nixpkgs.nixlore.dev>
In-Reply-To: <140147@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#issuecomment-1015691133
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an option alias helps, but it doesn't fully fix the issue. The database path should probably be conditional on `stateVersion` as well.
