From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform_0_{12,13,14,15}: help users upgrade
Date: Thu, 17 Jun 2021 15:29:20 +0000
Message-ID: <127203.c863338194@nixpkgs.nixlore.dev>
In-Reply-To: <127203@nixpkgs.nixlore.dev>
References: <127203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127203#issuecomment-863338194
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the default version of `terraform` at the same time as dropping 0.12 doesn't feel great. Changing the default and leaving it in for at least another month would be IMO a little nicer to end users.

At least my position is that changing the default version and dropping the previous default at the same time is a bit forceful, especially for software like Terraform.
