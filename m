From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma: remove crypt
Date: Thu, 30 Mar 2023 11:31:16 +0000
Message-ID: <223895.c1490141798@nixpkgs.nixlore.dev>
In-Reply-To: <223895@nixpkgs.nixlore.dev>
References: <223895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223895#issuecomment-1490141798
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is [drafting a release](https://git.pleroma.social/pleroma/pleroma/-/merge_requests/3863), I think we won't have to fetch the patch in the end.

Let's use the libxcrypt-legacy trick to unblock the situation in the meantime.
