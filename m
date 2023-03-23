From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-scm: init at v0.1.5
Date: Thu, 23 Mar 2023 21:24:32 +0000
Message-ID: <222409.r1355670579@nixpkgs.nixlore.dev>
In-Reply-To: <222409@nixpkgs.nixlore.dev>
References: <222409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222409#pullrequestreview-1355670579
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

there is a bug with `os-release-name`'s regex and it doesn't work on NixOS because of the parenthesis in `PRETTY_NAME`, but it should work fine on other distros

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
