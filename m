From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: cacerts always needs backporting
Date: Mon, 13 Feb 2023 03:06:47 +0000
Message-ID: <124966.c1427265352@nixpkgs.nixlore.dev>
In-Reply-To: <124966@nixpkgs.nixlore.dev>
References: <124966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124966#issuecomment-1427265352
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not perfect: will mislabel changes on stable branches probably, but I think that is a reasonable tradeoff.

Based on the recent activity in https://github.com/actions/labeler/pull/203, it looks like we might be getting branch-specific labelling soon.

> This will remove the label on any not matching path IIRC

Yup, looks like `sync-labels` is entirely stateless, and will happily remove labels the bot didn't add. That seems like a bigger blocker.
