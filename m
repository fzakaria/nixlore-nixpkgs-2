From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 07 Sep 2021 14:32:30 +0000
Message-ID: <130380.c914357133@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-914357133
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@davidak what is the status of that?

it is usable and fixes some annoying issues, but also introduces new issues.

the biggest issue is that locking the screen does not work, which could be considered a security risk. we need help from upstream to fix it

>Should we merge it

i would like to merge this as soon as the locking is fixed
