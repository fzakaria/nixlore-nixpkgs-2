From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx-redux: init at 0093bea292920f1d1c3eb7515026b4153fe2e926
Date: Tue, 25 Apr 2023 01:07:44 +0000
Message-ID: <227972.c1521020590@nixpkgs.nixlore.dev>
In-Reply-To: <227972@nixpkgs.nixlore.dev>
References: <227972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227972#issuecomment-1521020590
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Runs well, except the sound which doesn't work for me (NixOS). I will address with follow-up commits when I figure it out.

I've managed to fix the sound so that's included now. Only PA/ALSA though, I guess there should be flags enabling all the backends or something.
