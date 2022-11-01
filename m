From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.7.0 -> 0.7.1
Date: Tue, 01 Nov 2022 18:07:51 +0000
Message-ID: <199017.r1163819945@nixpkgs.nixlore.dev>
In-Reply-To: <199017@nixpkgs.nixlore.dev>
References: <199017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199017#pullrequestreview-1163819945
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only change that might be breaking is
> --force no longer forces domain name revalidation by default, a new argument --force-validation has been added for that

Doesn't seem to be anything that is typically scripted anyway, so it should be fine (and very minor).
My things all still work.

Reviewed-by: pstn <pstn@users.noreply.github.com>
