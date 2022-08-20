From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: init at 2022.8.29.6
Date: Sat, 20 Aug 2022 07:19:19 +0000
Message-ID: <187521.r1079479141@nixpkgs.nixlore.dev>
In-Reply-To: <187521@nixpkgs.nixlore.dev>
References: <187521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187521#pullrequestreview-1079479141
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance it looks like that the tests could be executed by `pytest`.

```nix
  checkInputs = [
    pytestCheckHook
  ];
```
