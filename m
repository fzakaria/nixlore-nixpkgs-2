From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: 2.3.4 -> 2.4.1
Date: Thu, 06 Oct 2022 12:16:08 +0000
Message-ID: <194113.r1132892590@nixpkgs.nixlore.dev>
In-Reply-To: <194113@nixpkgs.nixlore.dev>
References: <194113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194113#pullrequestreview-1132892590
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks good to me.

Re: the checkPhase, I agree that does sound weird. I'm pretty sure I saw tests being run, will try to verify at some point but I don't think that should block this change. Perhaps it has something to do with the checkPhase vs installCheckPhase stuff for Python packages.

Were you able to run the airflow web UI? That's a good check to do if possible, although it's obviously a manual step.

Reviewed-by: gbpdt <gbpdt@users.noreply.github.com>
