From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hassil: 0.1.3 -> 0.1.4
Date: Sun, 01 Jan 2023 03:08:57 +0000
Message-ID: <208219.c1368336110@nixpkgs.nixlore.dev>
In-Reply-To: <208219@nixpkgs.nixlore.dev>
References: <208219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208219#issuecomment-1368336110
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ echo "what is the temperature in the living room" | ./result/bin/hassil en.yaml --areas 'living room'
INFO:hassil:Area names: ['living room']
INFO:hassil:Device/Entity names: []
Reading sentences from stdin...
{'intent': 'HassClimateGetTemperature', 'area': 'living room', 'domain': 'climate'}
