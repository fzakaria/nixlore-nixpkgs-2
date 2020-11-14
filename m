From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-testmon: skip broken tests
Date: Sat, 14 Nov 2020 22:36:05 +0000
Message-ID: <103786.c727274857@nixpkgs.nixlore.dev>
In-Reply-To: <103786@nixpkgs.nixlore.dev>
References: <103786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103786#issuecomment-727274857
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they're using semantic versioning, there would be no change in the API. I would not feel comfortable installing a test suite for which its own tests are failing. How would you know the library is functioning as expected and bugs were not introduced between 1.0.2 and 1.0.3?
