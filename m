From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: mark enableGlusterFS as broken
Date: Thu, 03 Jun 2021 02:05:27 +0000
Message-ID: <112358.c853503939@nixpkgs.nixlore.dev>
In-Reply-To: <112358@nixpkgs.nixlore.dev>
References: <112358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112358#issuecomment-853503939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke sambaFull, because it sets `enableGlusterFS = true;`.
