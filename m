From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2020.19 -> 1.2020.26
Date: Wed, 06 Jan 2021 13:29:55 +0000
Message-ID: <108563.c755299451@nixpkgs.nixlore.dev>
In-Reply-To: <108563@nixpkgs.nixlore.dev>
References: <108563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108563#issuecomment-755299451
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108563` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- plantuml
- python37Packages.sphinxcontrib_plantuml
- python38Packages.sphinxcontrib_plantuml
- python39Packages.sphinxcontrib_plantuml

Tested with this diagram:
```plantuml
@startuml
Alice -> Bob: Authentication Request
Bob --> Alice: Authentication Response

Alice -> Bob: Another authentication Request
Alice <-- Bob: Another authentication Response
@enduml
```
Result:
![test](https://user-images.githubusercontent.com/844343/103773681-342a1400-500a-11eb-92b1-ca2cb2f803ec.png)
