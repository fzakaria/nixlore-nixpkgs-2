From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Sun, 25 Oct 2020 21:06:11 +0000
Message-ID: <101207.c716212020@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716212020
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First revert 4effe769e2b892aa2d406486b2800e4309b565af on staging-next. Then merge master into staging-next, and then into staging, and then on staging revert the revert commit 17f5305. That should keep the staging changes, as well as the commit from the PR that you wanted to merge.
