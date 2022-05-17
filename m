From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Fix broken error suppression in setup script
Date: Tue, 17 May 2022 21:08:16 +0000
Message-ID: <171227.c1129319078@nixpkgs.nixlore.dev>
In-Reply-To: <171227@nixpkgs.nixlore.dev>
References: <171227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171227#issuecomment-1129319078
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I am looking at this again, I think the correct fix was to delete the comment and leave the code behaviour alone, or to do as you suggest, but without error suppression: run `app: enable` for each app so that one failing to install does not prevent the others from installing.  Which would you prefer?
