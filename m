From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, python3Packages.apache-airflow still broken due to sqlalchemy requirements
Date: Sun, 14 May 2023 22:51:41 +0000
Message-ID: <231944.c1547019401@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944#issuecomment-1547019401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion is still: airflow shouldnt live in python-modules. Can use its own package overrides then. Can even coerce itself into a library inside its own package set
