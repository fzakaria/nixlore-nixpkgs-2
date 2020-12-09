From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maestral-gui: 1.2.1 -> 1.3.1
Date: Wed, 09 Dec 2020 00:48:22 +0000
Message-ID: <106361.c741341155@nixpkgs.nixlore.dev>
In-Reply-To: <106361@nixpkgs.nixlore.dev>
References: <106361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106361#issuecomment-741341155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
python38Packages.wrapio.log                                                                                                                                                                 109:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python39Packages.wrapio.log                                                                                                                                                                 109:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python38Packages.survey.log                                                                                                                                                                 131:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python37Packages.survey.log                                                                                                                                                                 131:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python39Packages.survey.log                                                                                                                                                                 131:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python37Packages.wrapio.log                                                                                                                                                                 109:Ran 0 tests in 0.000s  
```

Please add ``doCheck = false;`` and pythonImportsCheck.
