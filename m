From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: default more explicitly to no modules
Date: Sun, 06 Feb 2022 08:29:30 +0000
Message-ID: <158333.c1030776549@nixpkgs.nixlore.dev>
In-Reply-To: <158333@nixpkgs.nixlore.dev>
References: <158333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158333#issuecomment-1030776549
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks anyone who relied on setting the top-level `modules = nginxModulesList` in order to configure openresty, but I'd like to believe that no one intentionally did that.
