From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: fix build
Date: Sat, 08 Apr 2023 09:23:17 +0000
Message-ID: <225266.r1376742220@nixpkgs.nixlore.dev>
In-Reply-To: <225266@nixpkgs.nixlore.dev>
References: <225266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225266#pullrequestreview-1376742220
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`cargoPatches` should be removed since we don't use it anymore. And the comment on magnus-opus moved next to `cargoLock` to make it clear the change from upstream.

The rest LGTM!
