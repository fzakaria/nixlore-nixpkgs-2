From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud: init at 22.0.0; 21.0.2 -> 21.0.3; 20.0.7 -> 20.0.11
Date: Thu, 08 Jul 2021 15:05:20 +0000
Message-ID: <129620.c876516654@nixpkgs.nixlore.dev>
In-Reply-To: <129620@nixpkgs.nixlore.dev>
References: <129620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129620#issuecomment-876516654
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this needs a backport (including a backport for Nextcloud 22), I'd prefer to do it manually since we'll need different settings in the module and I'm not sure yet what to do about nextcloud19 (which I should've removed before 21.05, but I forgot about it :/ ).

Hence setting the 'needs: port to stable` label, but not the one for the GH actions.
