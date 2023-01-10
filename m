From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbqn: Fix Darwin No Lib Output
Date: Tue, 10 Jan 2023 16:40:59 +0000
Message-ID: <209947.c1377545503@nixpkgs.nixlore.dev>
In-Reply-To: <209947@nixpkgs.nixlore.dev>
References: <209947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209947#issuecomment-1377545503
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better solution is to not create these outputs on macOS at all, since they'd be empty. You can make the `outputs` list depend on the platform.
