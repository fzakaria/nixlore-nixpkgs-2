From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt_9: init at 9.0.0
Date: Mon, 22 Aug 2022 16:51:11 +0000
Message-ID: <187482.c1222630295@nixpkgs.nixlore.dev>
In-Reply-To: <187482@nixpkgs.nixlore.dev>
References: <187482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187482#issuecomment-1222630295
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, creating seperate attribute paths for all new releases doesn't seem the greatest. It was originally done for version 8 as many packages broke with the update, but (AFAIK?) that shouldn't be the case with this update.

The packages still using version 7 should get updated to the latest, so that we can remove it.

For now I suppose this is fine, maybe we should also introduce a temporary `fmt_latest` attribute which we can switch other packages to?
