From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Tue, 23 May 2023 14:28:25 +0000
Message-ID: <225748.c1559528666@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1559528666
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted for mentioning it in the breaking changes for the unstable channel thread because, ideally, the user should not see any change and the rest would be caught by unstable users.

I guess there might be downstream users of the builder itself, so a release note mention could make sense.
