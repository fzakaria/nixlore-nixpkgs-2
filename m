From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Wed, 20 Jan 2021 13:44:55 +0000
Message-ID: <106696.c763614785@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-763614785
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bhipple @costrouc @ingenieroariel Can anyone of you review this? It's a big change and it worries me that it seems to bitrot already, while there a security issue with the whole thing.

@mweinelt I can run the latest version this weekend to verify that the binary and libraries work as expected. Airflow has a lot of dependencies and I am afraid this kind of work will be needed before every NixOS release. :/
