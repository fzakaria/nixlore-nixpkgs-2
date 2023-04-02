From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-image-renderer: fix setting name
Date: Sun, 02 Apr 2023 19:12:29 +0000
Message-ID: <224369.r1368129627@nixpkgs.nixlore.dev>
In-Reply-To: <224369@nixpkgs.nixlore.dev>
References: <224369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224369#pullrequestreview-1368129627
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From what I can tell, the option has always been called `server_url` in Grafana since its initial implementation in https://github.com/grafana/grafana/pull/11966 (2018)

See https://github.com/grafana/grafana/blob/80d694d205847869cd4bbe5017f85d4cd4d060eb/pkg/setting/setting.go#L635

Seems to have slipped through the RFC42 refactor (#191768):
9f963f36e521b36e7ac08f09c65659cb58929d98
(`RENDERING_SERVER_URL` -> `rendering.url`)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
