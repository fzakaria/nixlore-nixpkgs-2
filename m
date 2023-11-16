From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Thu, 16 Nov 2023 16:56:45 +0000
Message-ID: <249523.c1814849259@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1814849259
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easy fix for this is to overlay `django` to `django_3`. I would assume overlaying it only in Seafile's dependencies would work, but I'm not sure how it would play with other Django-related dependencies and I haven't tried it.
