From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner module re-registers too often.
Date: Mon, 01 Aug 2022 10:30:33 +0000
Message-ID: <158284.c1201018121@nixpkgs.nixlore.dev>
In-Reply-To: <158284@nixpkgs.nixlore.dev>
References: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284#issuecomment-1201018121
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. It makes sense to only register if the runner token is missing or invalid. That would allow for another module option or service to inject those tokens if you want to get them out of band.
