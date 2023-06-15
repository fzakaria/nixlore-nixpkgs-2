From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Thu, 15 Jun 2023 18:17:33 +0000
Message-ID: <237759.c1593528659@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#issuecomment-1593528659
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind what the exact mechanism is, but IMHO it's definitely more sensible than what we have now to have /tmp actually be cleaned up, including if it's still on a fundamentally persistent filesystem :)
