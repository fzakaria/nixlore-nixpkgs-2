From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 20 May 2021 06:07:48 +0000
Message-ID: <101367.c844732708@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-844732708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar sorry for bumping something from over a year ago but I managed to find my way here mostly because of your comments on discourse (in the above mentioned and others). Are there any updates on this?

Not really, the last suggestion by @xfix was to make that eval message different for nixUnstable and nixStable users, but (now) I _think_ it's not possible to do it - `nixpkgs` on it's own doesn't know what nix version is used. Hence my opinion is that to give "unstable" nix more respect, this PR is one of the things we could improve.

> I know things might be a bit wild in your neck of the woods right about now.

Thanks a lot for your concern :relaxed:. It's not such a big deal in the area where I live in.
