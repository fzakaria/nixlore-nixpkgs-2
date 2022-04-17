From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable ca-bundle if activated http3 protocol
Date: Sun, 17 Apr 2022 17:03:16 +0000
Message-ID: <169050.c1100916158@nixpkgs.nixlore.dev>
In-Reply-To: <169050@nixpkgs.nixlore.dev>
References: <169050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169050#issuecomment-1100916158
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this need to go to staging? Or rather, does this rely on changes already in staging? Because it seems like this only affects `curlHTTP3`, so it could probably just go to master.
