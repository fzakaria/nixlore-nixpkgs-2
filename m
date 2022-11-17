From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Thu, 17 Nov 2022 00:55:45 +0000
Message-ID: <193783.r1183532726@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#pullrequestreview-1183532726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your attribute ordering is a bit off. It should be after src like:
- src
- propagatedBuildInputs 
- checkInputs
- preCheck
- pytestFlagsArray
- pythonImportsCheck 
- meta
