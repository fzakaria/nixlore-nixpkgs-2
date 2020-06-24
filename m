From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Wed, 24 Jun 2020 22:58:08 +0000
Message-ID: <91446.r437061677@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#pullrequestreview-437061677
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

or-tools looks good. Upstream wants 3.12.2, I’m sure 3.12.3 is fine.

I’m somewhat worried that future or-tools versions may require newer protobuf than our default protobuf again, but if we’re planning to keep the default protobuf up to date now, that shouldn’t be an issue.

Reviewed-by: andersk <andersk@users.noreply.github.com>
