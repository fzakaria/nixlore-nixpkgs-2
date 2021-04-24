From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.8.1 -> 0.8.2
Date: Sat, 24 Apr 2021 14:28:52 +0000
Message-ID: <119962.c826101259@nixpkgs.nixlore.dev>
In-Reply-To: <119962@nixpkgs.nixlore.dev>
References: <119962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119962#issuecomment-826101259
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… I mean I understand why the change is necessary in order to bump nheko; but I feel uneasy about having our default lmdbxx be a version that may not be the one people would by default think it is.

I'm thinking it may be better to keep the old lmdbxx, and have an lmdbxx-cpp17 or equivalent for the new version; and once the world will have switched to the new lmdbxx make lmdbxx-cpp17 be the default. What do you think?
