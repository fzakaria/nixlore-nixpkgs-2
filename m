From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Wed, 17 Feb 2021 18:36:54 +0000
Message-ID: <112373.c780763149@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-780763149
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we really need a staging/staging-next workflow

U mean that we should duplicate the workflow that we have on master? I think staging-next on master only became needed because there's so much development and rebuilds that we need to batch them. But on release branches it's mainly security updates, and ideally we'd have the quickest route to deliver those.
