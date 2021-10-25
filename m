From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shells autoenable
Date: Mon, 25 Oct 2021 08:29:25 +0000
Message-ID: <142737.c950661801@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737#issuecomment-950661801
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it's probably not a concern now (there are only three shell modules), but this could slow down the evaluation: for every shell this loops through `users.users`. I wonder if there's an other way...
