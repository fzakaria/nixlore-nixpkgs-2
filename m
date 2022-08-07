From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "docker-compose build" fails due to networking issue, "docker build" is fine
Date: Sun, 07 Aug 2022 11:47:25 +0000
Message-ID: <185418.c1207390224@nixpkgs.nixlore.dev>
In-Reply-To: <185418@nixpkgs.nixlore.dev>
References: <185418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185418#issuecomment-1207390224
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 thank you for your suggestion regarding BuildKit, I don't know much about it, but looks like it's the source of my issue

Do you have any idea why having BuildKit enabled would be causing network issues inside a container that's being built?
